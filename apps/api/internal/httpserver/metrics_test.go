package httpserver

import (
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	"github.com/gin-gonic/gin"
)

func TestMetricsMiddlewareUsesRouteTemplates(t *testing.T) {
	gin.SetMode(gin.TestMode)
	registry := newMetricsRegistry()
	router := gin.New()
	router.Use(metricsMiddleware(registry))
	router.GET("/species/:id", func(ctx *gin.Context) { ctx.Status(http.StatusCreated) })
	router.ServeHTTP(httptest.NewRecorder(), httptest.NewRequest(http.MethodGet, "/species/one", nil))
	router.ServeHTTP(httptest.NewRecorder(), httptest.NewRequest(http.MethodGet, "/species/two", nil))
	output := registry.render()
	if !strings.Contains(output, `fungi_http_requests_total{method="GET",route="/species/:id",status="201"} 2`) || strings.Contains(output, "/species/one") {
		t.Fatalf("metrics must use bounded route templates:\n%s", output)
	}
}

func TestMetricsRecordsRateLimitedRequests(t *testing.T) {
	registry := newMetricsRegistry()
	registry.observe(http.MethodPost, "/api/auth/login", http.StatusTooManyRequests, 10*time.Millisecond, "auth")
	output := registry.render()
	for _, expected := range []string{`fungi_rate_limited_requests_total{scope="auth"} 1`, "fungi_http_request_duration_seconds_sum", "fungi_process_uptime_seconds", "fungi_security_audit_integrity_valid"} {
		if !strings.Contains(output, expected) {
			t.Fatalf("metrics output missing %q:\n%s", expected, output)
		}
	}
}

func TestMetricsHandlerUsesPrometheusContentType(t *testing.T) {
	router := gin.New()
	router.GET("/metrics", metricsHandler(newMetricsRegistry()))
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/metrics", nil))
	if response.Code != http.StatusOK || !strings.HasPrefix(response.Header().Get("Content-Type"), "text/plain") {
		t.Fatalf("unexpected metrics response: status=%d content-type=%q", response.Code, response.Header().Get("Content-Type"))
	}
}
