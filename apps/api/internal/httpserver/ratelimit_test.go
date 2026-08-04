package httpserver

import (
	"net/http"
	"net/http/httptest"
	"testing"
	"time"

	"github.com/gin-gonic/gin"
)

func TestRateLimitMiddlewareRejectsExcessRequests(t *testing.T) {
	gin.SetMode(gin.TestMode)
	limiter := newFixedWindowLimiter()
	now := time.Date(2026, 7, 26, 0, 0, 0, 0, time.UTC)
	limiter.now = func() time.Time { return now }
	router := gin.New()
	router.Use(rateLimitMiddleware(limiter, 2, 10, 10))
	router.POST("/api/auth/login", func(ctx *gin.Context) { ctx.Status(http.StatusNoContent) })
	for attempt := 1; attempt <= 3; attempt++ {
		response := httptest.NewRecorder()
		request := httptest.NewRequest(http.MethodPost, "/api/auth/login", nil)
		request.RemoteAddr = "192.0.2.1:1234"
		router.ServeHTTP(response, request)
		if attempt <= 2 && response.Code != http.StatusNoContent {
			t.Fatalf("attempt %d status = %d", attempt, response.Code)
		}
		if attempt == 3 {
			if response.Code != http.StatusTooManyRequests || response.Header().Get("Retry-After") == "" || response.Header().Get("X-RateLimit-Remaining") != "0" {
				t.Fatalf("unexpected limited response: status=%d headers=%v", response.Code, response.Header())
			}
		}
	}
}

func TestRateLimitMiddlewareResetsAndScopesByClient(t *testing.T) {
	limiter := newFixedWindowLimiter()
	now := time.Date(2026, 7, 26, 0, 0, 0, 0, time.UTC)
	limiter.now = func() time.Time { return now }
	if allowed, _, _ := limiter.allow("search:one", 1, time.Minute); !allowed {
		t.Fatal("first request should be allowed")
	}
	if allowed, _, _ := limiter.allow("search:one", 1, time.Minute); allowed {
		t.Fatal("second request in the same window should be rejected")
	}
	if allowed, _, _ := limiter.allow("search:two", 1, time.Minute); !allowed {
		t.Fatal("a different client should have an independent quota")
	}
	now = now.Add(time.Minute)
	if allowed, remaining, _ := limiter.allow("search:one", 1, time.Minute); !allowed || remaining != 0 {
		t.Fatal("quota should reset in the next window")
	}
}

func TestRateLimitMiddlewareIgnoresUnmatchedRoutes(t *testing.T) {
	rule, matched := matchRateLimitRule(http.MethodGet, "/healthz", 1, 1, 1)
	if matched || rule.limit != 0 {
		t.Fatalf("health checks must not be rate limited: %+v", rule)
	}
}
