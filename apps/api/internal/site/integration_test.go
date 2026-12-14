package site

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"net/http/httptest"
	"os"
	"slices"
	"strings"
	"testing"
	"time"

	"fungi-wiki/apps/api/internal/auth"
	"fungi-wiki/apps/api/migrations"
	"fungi-wiki/apps/api/pkg/database"
	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

// Never run migrations or write fixtures in the database supplied by the caller.
func newTestDatabase(t *testing.T) *pgxpool.Pool {
	t.Helper()
	url := os.Getenv("TEST_DATABASE_URL")
	if url == "" {
		t.Skip("set TEST_DATABASE_URL to run PostgreSQL integration tests")
	}
	ctx := t.Context()
	root, err := database.Connect(ctx, url)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(root.Close)
	name := fmt.Sprintf("cms_test_%d", time.Now().UnixNano())
	if _, err := root.Exec(ctx, "CREATE DATABASE "+name+" TEMPLATE template0"); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		if _, err := root.Exec(context.Background(), "DROP DATABASE "+name); err != nil {
			t.Error(err)
		}
	})
	cfg := root.Config()
	cfg.ConnConfig.Database = name
	pool, err := pgxpool.NewWithConfig(ctx, cfg)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(pool.Close)
	return pool
}

func TestSitePostgres(t *testing.T) {
	pool := newTestDatabase(t)
	ctx := t.Context()
	for i := 0; i < 2; i++ {
		if err := migrations.Run(ctx, pool); err != nil {
			t.Fatal(err)
		}
	}
	names, err := migrations.Names()
	if err != nil {
		t.Fatal(err)
	}
	var count int
	if err := pool.QueryRow(ctx, "SELECT count(*) FROM schema_migrations").Scan(&count); err != nil || count != len(names) {
		t.Fatalf("applied %d of %d migrations: %v", count, len(names), err)
	}

	router := gin.New()
	tokens := auth.NewTokenService("test")
	api := router.Group("/api")
	Register(api, api.Group("/admin", auth.Authenticate(tokens), auth.AuthorizeAdmin()), pool)
	issue := func(role string) string {
		t.Helper()
		var id string
		if err := pool.QueryRow(ctx, `INSERT INTO users(email, password_hash, display_name, role)
			VALUES ($1,'test',$2,$2) RETURNING id::text`, role+"@example.org", role).Scan(&id); err != nil {
			t.Fatal(err)
		}
		token, _, err := tokens.Issue(auth.User{ID: id, Role: role})
		if err != nil {
			t.Fatal(err)
		}
		return token
	}
	admin, operator := issue("admin"), issue("operator")
	call := func(path, token string, body any, want int, dest any) {
		t.Helper()
		method := "GET"
		if body != nil {
			method = "POST"
		}
		payload, err := json.Marshal(body)
		if err != nil {
			t.Fatal(err)
		}
		req := httptest.NewRequest(method, "/api/"+path, bytes.NewReader(payload))
		if token != "" {
			req.Header.Set("Authorization", "Bearer "+token)
		}
		w := httptest.NewRecorder()
		router.ServeHTTP(w, req)
		if w.Code != want {
			t.Fatalf("%s %s: got %d want %d: %s", method, path, w.Code, want, w.Body)
		}
		if dest != nil {
			if err := json.Unmarshal(w.Body.Bytes(), dest); err != nil {
				t.Fatal(err)
			}
		}
	}
	var before, after map[string]int
	call("site/stats", "", nil, 200, &before)
	if len(before) != 4 || before["species"] == 0 || before["functions"] == 0 || before["evidences"] == 0 || before["pathways"] == 0 {
		t.Fatalf("missing public statistics: %v", before)
	}
	if _, err := pool.Exec(ctx, `
        INSERT INTO species(slug,latin_name,status) VALUES ('stats-test','Stats fixture','draft');
        INSERT INTO pathways(code,name,status) VALUES ('stats-test','Stats fixture','draft')`); err != nil {
		t.Fatal(err)
	}
	call("site/stats", "", nil, 200, &after)
	if after["species"] != before["species"] || after["pathways"] != before["pathways"] {
		t.Fatalf("drafts visible in stats: %v => %v", before, after)
	}
	type saved struct{ ID, RemovedFeatured int }
	save := func(base int, publish bool, data Content, want int) saved {
		t.Helper()
		token := operator
		if publish {
			token = admin
		}
		var result saved
		call("admin/site", token, gin.H{"base": base, "content": data, "publish": publish}, want, &result)
		return result
	}
	var live *Content
	call("site", "", nil, 200, &live)
	if live != nil {
		t.Fatal("expected default site")
	}
	_, err = pool.Exec(ctx, `INSERT INTO species(slug, latin_name, status)
		VALUES ('cms-z','Test Z','published'),('cms-a','Test A','published'),('cms-y','Test Y','published')`)
	if err != nil {
		t.Fatal(err)
	}
	content := fixture()
	content.Featured = []string{"cms-z", "cms-a", "cms-y"}
	content.Logo = "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII="
	// Simulate a snapshot stored before image deduplication.
	var legacyID int
	if err := pool.QueryRow(ctx, "INSERT INTO site_versions(content,published) VALUES ($1,false) RETURNING id", content).Scan(&legacyID); err != nil {
		t.Fatal(err)
	}
	var old Content
	call(fmt.Sprintf("admin/site/%d", legacyID), operator, nil, 200, &old)
	if old.Logo != content.Logo {
		t.Fatal("lost inline image")
	}
	published := save(legacyID, true, old, 201)
	save(legacyID, false, content, 409)
	if _, err := pool.Exec(ctx, "UPDATE species SET status='archived' WHERE slug='cms-a'"); err != nil {
		t.Fatal(err)
	}
	content.Title = "未发布的修改"
	draft := save(published.ID, false, content, 201)
	if draft.RemovedFeatured != 1 {
		t.Fatal("expected a stale recommendation to be removed")
	}
	call("site", "", nil, 200, &live)
	if live == nil || live.Title != old.Title || live.Logo != old.Logo || !slices.Equal(live.Featured, []string{"cms-z", "cms-y"}) {
		t.Fatalf("unexpected public version: %+v", live)
	}
	save(draft.ID, true, content, 400) // cannot add the archived entry back
	content.Featured = live.Featured
	latest := draft.ID
	for i := 0; i < historyLimit; i++ {
		latest = save(latest, false, content, 201).ID
	}
	type page struct {
		History                 []struct{ ID int }
		Content                 *Content
		NextBefore, PublishedID int
	}
	var first, second page
	call("admin/site", admin, nil, 200, &first)
	if first.Content == nil || first.Content.Logo != content.Logo || first.Content.Title != content.Title || !slices.Equal(first.Content.Featured, live.Featured) {
		t.Fatalf("unexpected editor content: %+v", first.Content)
	}
	if len(first.History) != historyLimit || first.NextBefore != first.History[historyLimit-1].ID || first.PublishedID != published.ID {
		t.Fatalf("unexpected first page: %+v", first)
	}
	call("admin/site?before=0", admin, nil, 400, nil)
	call(fmt.Sprintf("admin/site?before=%d", first.NextBefore), admin, nil, 200, &second)
	if len(second.History) != 3 || second.History[0].ID != draft.ID || second.NextBefore != 0 || second.Content != nil {
		t.Fatalf("unexpected second page: %+v", second)
	}
	call(fmt.Sprintf("admin/site/%d", legacyID), admin, nil, 200, &old)
	if !slices.Equal(old.Featured, live.Featured) {
		t.Fatalf("stale recommendation in historical preview: %v", old.Featured)
	}
	save(latest, true, old, 201)
	if err := pool.QueryRow(ctx, "SELECT count(*) FROM site_images").Scan(&count); err != nil || count != 1 {
		t.Fatalf("expected one shared image, got %d: %v", count, err)
	}
	if err := pool.QueryRow(ctx, `SELECT count(*) FROM site_versions WHERE content ? 'logo'`).Scan(&count); err != nil || count != 1 {
		t.Fatalf("only the legacy snapshot should store its inline image, got %d: %v", count, err)
	}
	if _, err := pool.Exec(ctx, "UPDATE schema_migrations SET checksum='changed' WHERE name LIKE '036_%'"); err != nil {
		t.Fatal(err)
	}
	if err := migrations.Run(ctx, pool); err == nil || !strings.Contains(err.Error(), "modified after being applied") {
		t.Fatalf("expected a checksum error, got %v", err)
	}
}
