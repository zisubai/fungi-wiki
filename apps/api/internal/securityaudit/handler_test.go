package securityaudit

import (
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	"github.com/gin-gonic/gin"
)

type fakeRepository struct {
	filter    ListFilter
	items     []Event
	integrity IntegrityResult
}

func (repository *fakeRepository) Record(context.Context, EventInput) error { return nil }
func (repository *fakeRepository) List(_ context.Context, filter ListFilter) (Page, error) {
	repository.filter = filter
	return Page{Items: repository.items, Total: len(repository.items), Limit: filter.Limit, Offset: filter.Offset}, nil
}
func (repository *fakeRepository) VerifyIntegrity(context.Context) (IntegrityResult, error) {
	return repository.integrity, nil
}

func TestExportSecurityEventsAsSafeCSV(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repository := &fakeRepository{items: []Event{{ID: "one", EventType: "authentication", Outcome: "failure", Action: "login", ActorEmail: "=formula@example.com", ClientIP: "192.0.2.1", RequestID: "request-1", CreatedAt: time.Date(2026, 7, 26, 0, 0, 0, 0, time.UTC)}}}
	router := gin.New()
	RegisterAdminRoutes(router.Group("/security-events"), repository)
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/security-events/export?eventType=authentication&outcome=failure", nil))
	if response.Code != http.StatusOK || !strings.HasPrefix(response.Header().Get("Content-Type"), "text/csv") || !strings.Contains(response.Header().Get("Content-Disposition"), "security-events-") {
		t.Fatalf("unexpected export response: status=%d headers=%v", response.Code, response.Header())
	}
	if response.Header().Get("X-Export-Count") != "1" {
		t.Fatalf("export count = %q", response.Header().Get("X-Export-Count"))
	}
	body := response.Body.String()
	if !strings.Contains(body, "身份") && !strings.Contains(body, "事件类型") {
		t.Fatalf("missing CSV header: %q", body)
	}
	if !strings.Contains(body, "'=formula@example.com") {
		t.Fatalf("CSV formula was not neutralized: %q", body)
	}
}

func TestSafeCSVNeutralizesFormulaPrefixes(t *testing.T) {
	for _, value := range []string{"=SUM(1,1)", "+cmd", "-1", "@value"} {
		if got := safeCSV(value); !strings.HasPrefix(got, "'") {
			t.Fatalf("safeCSV(%q) = %q", value, got)
		}
	}
	if got := safeCSV("normal"); got != "normal" {
		t.Fatalf("ordinary value changed to %q", got)
	}
}

func TestListAppliesSecurityEventFilters(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repository := &fakeRepository{}
	router := gin.New()
	RegisterAdminRoutes(router.Group("/security-events"), repository)
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/security-events?eventType=rate_limited&outcome=blocked&limit=20&offset=40", nil))
	if response.Code != http.StatusOK || repository.filter.EventType != "rate_limited" || repository.filter.Outcome != "blocked" || repository.filter.Limit != 20 || repository.filter.Offset != 40 {
		t.Fatalf("unexpected response/filter: status=%d filter=%+v", response.Code, repository.filter)
	}
}

func TestVerifySecurityEventIntegrity(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repository := &fakeRepository{integrity: IntegrityResult{Valid: true, CheckedEvents: 42, CheckedAt: time.Now()}}
	router := gin.New()
	RegisterAdminRoutes(router.Group("/security-events"), repository)
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/security-events/integrity", nil))
	if response.Code != http.StatusOK || !strings.Contains(response.Body.String(), `"valid":true`) || !strings.Contains(response.Body.String(), `"checkedEvents":42`) {
		t.Fatalf("unexpected integrity response: status=%d body=%s", response.Code, response.Body.String())
	}
}
