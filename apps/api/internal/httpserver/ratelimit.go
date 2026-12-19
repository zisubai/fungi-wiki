package httpserver

import (
	"fmt"
	"net/http"
	"strconv"
	"sync"
	"time"

	"github.com/gin-gonic/gin"
)

type rateLimitEntry struct {
	windowStart time.Time
	count       int
}

type fixedWindowLimiter struct {
	mu      sync.Mutex
	entries map[string]rateLimitEntry
	now     func() time.Time
}

func newFixedWindowLimiter() *fixedWindowLimiter {
	return &fixedWindowLimiter{entries: make(map[string]rateLimitEntry), now: time.Now}
}

func (limiter *fixedWindowLimiter) allow(key string, limit int, window time.Duration) (bool, int, time.Duration) {
	now := limiter.now()
	limiter.mu.Lock()
	defer limiter.mu.Unlock()
	if len(limiter.entries) > 10000 {
		for entryKey, existing := range limiter.entries {
			if now.Sub(existing.windowStart) > 2*time.Hour {
				delete(limiter.entries, entryKey)
			}
		}
	}
	entry := limiter.entries[key]
	if entry.windowStart.IsZero() || now.Sub(entry.windowStart) >= window {
		entry = rateLimitEntry{windowStart: now}
	}
	entry.count++
	limiter.entries[key] = entry
	remaining := limit - entry.count
	if remaining < 0 {
		remaining = 0
	}
	retryAfter := window - now.Sub(entry.windowStart)
	return entry.count <= limit, remaining, retryAfter
}

type rateLimitRule struct {
	name   string
	limit  int
	window time.Duration
}

func rateLimitMiddleware(limiter *fixedWindowLimiter, loginLimit, searchLimit, recommendationLimit int) gin.HandlerFunc {
	return func(ctx *gin.Context) {
		rule, matched := matchRateLimitRule(ctx.Request.Method, ctx.Request.URL.Path, loginLimit, searchLimit, recommendationLimit)
		if !matched || rule.limit <= 0 {
			ctx.Next()
			return
		}
		key := fmt.Sprintf("%s:%s", rule.name, ctx.ClientIP())
		ctx.Set("rateLimitScope", rule.name)
		allowed, remaining, retryAfter := limiter.allow(key, rule.limit, rule.window)
		ctx.Header("X-RateLimit-Limit", strconv.Itoa(rule.limit))
		ctx.Header("X-RateLimit-Remaining", strconv.Itoa(remaining))
		ctx.Header("X-RateLimit-Reset", strconv.FormatInt(time.Now().Add(retryAfter).Unix(), 10))
		if !allowed {
			seconds := int(retryAfter.Round(time.Second) / time.Second)
			if seconds < 1 {
				seconds = 1
			}
			ctx.Header("Retry-After", strconv.Itoa(seconds))
			ctx.AbortWithStatusJSON(http.StatusTooManyRequests, gin.H{"message": "请求过于频繁，请稍后重试"})
			return
		}
		ctx.Next()
	}
}

func matchRateLimitRule(method, path string, loginLimit, searchLimit, recommendationLimit int) (rateLimitRule, bool) {
	minute := time.Minute
	switch {
	case method == http.MethodPost && (path == "/api/auth/login" || path == "/api/auth/register"):
		return rateLimitRule{name: "auth", limit: loginLimit, window: minute}, true
	case method == http.MethodGet && path == "/api/search":
		return rateLimitRule{name: "search", limit: searchLimit, window: minute}, true
	case method == http.MethodPost && path == "/api/admin/literature/abstract":
		return rateLimitRule{name: "abstract", limit: recommendationLimit, window: minute}, true
	case method == http.MethodPost && (path == "/api/recommendations" || path == "/api/recommendations/combinations"):
		return rateLimitRule{name: "recommendation", limit: recommendationLimit, window: minute}, true
	default:
		return rateLimitRule{}, false
	}
}
