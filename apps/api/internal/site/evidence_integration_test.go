package site

import (
	"encoding/json"
	"errors"
	"fungi-wiki/apps/api/internal/audit"
	"fungi-wiki/apps/api/internal/auth"
	"fungi-wiki/apps/api/internal/evidence"
	"fungi-wiki/apps/api/migrations"
	"github.com/gin-gonic/gin"
	"net/http/httptest"
	"strings"
	"testing"
)

func TestEvidenceReviewPostgres(t *testing.T) {
	db := newTestDatabase(t)
	ctx := t.Context()
	if err := migrations.Run(ctx, db); err != nil {
		t.Fatal(err)
	}
	const uid = "00000000-0000-4000-8000-000000000001"
	const reviewer = "00000000-0000-4000-8000-000000000002"
	if _, err := db.Exec(ctx, `INSERT INTO species(slug,latin_name,status) VALUES ('citation-a','Citation A','published'),('citation-b','Citation B','draft')`); err != nil {
		t.Fatal(err)
	}
	repo := evidence.NewPostgresRepository(db)
	reviews := audit.NewPostgresRepository(db)
	input := evidence.CreateInput{Title: "QA reference", Abstract: "测试摘要", DOI: "10.1234/qa", EvidenceLevel: "medium", Conclusion: "Note"}
	type result struct {
		id  string
		err error
	}
	ch := make(chan result, 2)
	for i := 0; i < 2; i++ {
		go func() { id, e := repo.Submit(ctx, "citation-a", uid, input); ch <- result{id, e} }()
	}
	a, b := <-ch, <-ch
	if a.err != nil {
		a, b = b, a
	}
	if a.err != nil || !errors.Is(b.err, evidence.ErrDuplicate) {
		t.Fatal(a.err, b.err)
	}
	if rows, err := repo.List(ctx, "citation-a"); err != nil || len(rows) != 0 {
		t.Fatal(rows, err)
	}
	pending, err := reviews.List(ctx, "pending")
	if err != nil {
		t.Fatal(err)
	}
	found := false
	for _, r := range pending {
		if r.ID == a.id && r.EntityName == "Citation A" && r.Details["doi"] == input.DOI {
			found = true
		}
	}
	if !found {
		t.Fatal("missing pending citation")
	}
	if _, err := reviews.Review(ctx, a.id, reviewer, true, ""); err != nil {
		t.Fatal(err)
	}
	if _, err := reviews.Review(ctx, a.id, reviewer, true, ""); !errors.Is(err, audit.ErrInvalidState) {
		t.Fatal(err)
	}
	if _, err := repo.Submit(ctx, "citation-a", uid, input); !errors.Is(err, evidence.ErrDuplicate) {
		t.Fatal(err)
	}
	id, err := repo.Submit(ctx, "citation-b", uid, input)
	if err != nil {
		t.Fatal(err)
	}
	if _, err = reviews.Review(ctx, id, reviewer, false, "check"); err != nil {
		t.Fatal(err)
	}
	history, err := repo.History(ctx, "citation-b")
	if err != nil || len(history) != 1 || history[0].Comment != "check" || history[0].Status != "rejected" || history[0].Input.DOI != input.DOI {
		t.Fatal(history, err)
	}
	if rows, err := repo.List(ctx, "citation-b"); err != nil || len(rows) != 0 {
		t.Fatal(rows, err)
	}
	id, err = repo.Submit(ctx, "citation-b", uid, input)
	if err != nil {
		t.Fatal(err)
	}
	if _, err = reviews.Review(ctx, id, reviewer, true, ""); err != nil {
		t.Fatal(err)
	}
	var records, links int
	if err = db.QueryRow(ctx, `SELECT count(distinct literature_id),count(*) FROM evidences WHERE reviewed_by=$1::uuid`, reviewer).Scan(&records, &links); err != nil || records != 1 || links != 2 {
		t.Fatal(records, links, err)
	}
	if rows, err := repo.List(ctx, "citation-a"); err != nil || len(rows) != 1 || rows[0].Abstract != input.Abstract {
		t.Fatal(rows, err)
	}
	input.Title = "Different"
	if _, err := repo.Submit(ctx, "citation-b", uid, input); !errors.Is(err, evidence.ErrConflict) {
		t.Fatal(err)
	}

	router := gin.New()
	admin := router.Group("/api/admin", func(c *gin.Context) {
		c.Set("role", c.GetHeader("Test-Role"))
		c.Set("userID", uid)
	}, auth.AuthorizeAdmin())
	evidence.RegisterAdminRoutes(admin.Group("/species"), repo)
	audit.RegisterAdminRoutes(admin.Group("/audits"), reviews)
	call := func(role, path, body string, want int) string {
		t.Helper()
		w := httptest.NewRecorder()
		req := httptest.NewRequest("POST", "/api/admin/"+path, strings.NewReader(body))
		req.Header.Set("Test-Role", role)
		router.ServeHTTP(w, req)
		if w.Code != want {
			t.Fatalf("got %d for %s: %s", w.Code, path, w.Body.String())
		}
		return w.Body.String()
	}
	const path = "species/citation-a/evidences"
	const body = `{"title":"Review test","conclusion":"Note","sourceUrl":"https://doi.org/10.1234/TEST"}`
	call("expert", path, body, 403)
	call("operator", path, `{"title":"Review test","conclusion":"Note","doi":"invalid"}`, 400)
	var receipt struct {
		AuditID string `json:"auditId"`
	}
	if err := json.Unmarshal([]byte(call("operator", path, body, 202)), &receipt); err != nil {
		t.Fatal(err)
	}
	call("operator", path, body, 409)
	route := "audits/" + receipt.AuditID
	call("operator", route+"/approve", "{}", 403)
	call("expert", route+"/reject", "{}", 400)
	call("expert", route+"/approve", "{}", 200)
	call("admin", route+"/approve", "{}", 409)
}
