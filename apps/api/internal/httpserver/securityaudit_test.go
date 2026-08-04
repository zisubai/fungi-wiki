package httpserver

import (
	"context"
	"net/http"
	"net/http/httptest"
	"testing"

	"github.com/gin-gonic/gin"

	"fungi-wiki/apps/api/internal/securityaudit"
)

type fakeSecurityEventRecorder struct{ events []securityaudit.EventInput }

func (recorder *fakeSecurityEventRecorder) Record(_ context.Context, input securityaudit.EventInput) error {
	recorder.events = append(recorder.events, input)
	return nil
}

func TestSecurityAuditMiddlewareRecordsAuthenticationWithoutBody(t *testing.T) {
	gin.SetMode(gin.TestMode)
	recorder := &fakeSecurityEventRecorder{}
	router := gin.New()
	router.Use(requestIDMiddleware(), securityAuditMiddleware(recorder))
	router.POST("/api/auth/login", func(ctx *gin.Context) { ctx.JSON(http.StatusUnauthorized, gin.H{"message": "invalid"}) })
	request := httptest.NewRequest(http.MethodPost, "/api/auth/login", nil)
	request.RemoteAddr = "192.0.2.20:1234"
	router.ServeHTTP(httptest.NewRecorder(), request)
	if len(recorder.events) != 1 {
		t.Fatalf("events = %d", len(recorder.events))
	}
	event := recorder.events[0]
	if event.EventType != "authentication" || event.Outcome != "failure" || event.ClientIP != "192.0.2.20" || event.RequestID == "" {
		t.Fatalf("unexpected security event: %+v", event)
	}
	if _, containsBody := event.Details["body"]; containsBody {
		t.Fatal("security audit must never store request bodies")
	}
}

func TestClassifySecurityEventCoversAdminWritesAndRateLimits(t *testing.T) {
	eventType, outcome, action, relevant := classifySecurityEvent(http.MethodPut, "/api/admin/species/:id", http.StatusOK)
	if !relevant || eventType != "admin_write" || outcome != "success" || action != "PUT /api/admin/species/:id" {
		t.Fatalf("unexpected admin classification: %s %s %s %v", eventType, outcome, action, relevant)
	}
	eventType, outcome, _, relevant = classifySecurityEvent(http.MethodGet, "/api/search", http.StatusTooManyRequests)
	if !relevant || eventType != "rate_limited" || outcome != "blocked" {
		t.Fatalf("unexpected rate-limit classification: %s %s %v", eventType, outcome, relevant)
	}
	if _, _, _, relevant = classifySecurityEvent(http.MethodGet, "/healthz", http.StatusOK); relevant {
		t.Fatal("health checks should not generate security events")
	}
	eventType, outcome, action, relevant = classifySecurityEvent(http.MethodGet, "/api/admin/security-events/export", http.StatusOK)
	if !relevant || eventType != "security_export" || outcome != "success" || action != "export security events" {
		t.Fatalf("unexpected export classification: %s %s %s %v", eventType, outcome, action, relevant)
	}
}

func TestSecurityAuditMiddlewareRecordsExportMetadata(t *testing.T) {
	recorder := &fakeSecurityEventRecorder{}
	router := gin.New()
	router.Use(requestIDMiddleware(), securityAuditMiddleware(recorder))
	router.GET("/api/admin/security-events/export", func(ctx *gin.Context) {
		ctx.Set("userID", "550e8400-e29b-41d4-a716-446655440000")
		ctx.Header("X-Export-Count", "42")
		ctx.Header("X-Export-Truncated", "true")
		ctx.Status(http.StatusOK)
	})
	request := httptest.NewRequest(http.MethodGet, "/api/admin/security-events/export?eventType=authentication&outcome=failure", nil)
	router.ServeHTTP(httptest.NewRecorder(), request)
	if len(recorder.events) != 1 {
		t.Fatalf("events = %d", len(recorder.events))
	}
	event := recorder.events[0]
	if event.EventType != "security_export" || event.ActorID == "" || event.Details["exportCount"] != "42" || event.Details["truncated"] != true || event.Details["eventTypeFilter"] != "authentication" {
		t.Fatalf("unexpected export audit event: %+v", event)
	}
}
