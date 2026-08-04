package httpserver

import (
	"context"
	"fmt"
	"log"
	"net/http"
	"strings"
	"time"

	"github.com/gin-gonic/gin"

	"fungi-wiki/apps/api/internal/securityaudit"
)

type securityEventRecorder interface {
	Record(context.Context, securityaudit.EventInput) error
}

func securityAuditMiddleware(recorder securityEventRecorder) gin.HandlerFunc {
	return func(ctx *gin.Context) {
		ctx.Next()
		eventType, outcome, action, relevant := classifySecurityEvent(ctx.Request.Method, ctx.FullPath(), ctx.Writer.Status())
		if !relevant {
			return
		}
		input := securityaudit.EventInput{
			EventType: eventType,
			Outcome:   outcome,
			Action:    action,
			ActorID:   ctx.GetString("userID"),
			ClientIP:  ctx.ClientIP(),
			RequestID: ctx.GetString("requestID"),
			Details: map[string]any{
				"method": ctx.Request.Method,
				"route":  normalizedRoute(ctx.FullPath(), ctx.Request.URL.Path),
				"status": ctx.Writer.Status(),
			},
		}
		if eventType == "security_export" {
			input.Details["eventTypeFilter"] = ctx.Query("eventType")
			input.Details["outcomeFilter"] = ctx.Query("outcome")
			input.Details["exportCount"] = ctx.Writer.Header().Get("X-Export-Count")
			input.Details["truncated"] = ctx.Writer.Header().Get("X-Export-Truncated") == "true"
		}
		recordCtx, cancel := context.WithTimeout(context.Background(), time.Second)
		defer cancel()
		if err := recorder.Record(recordCtx, input); err != nil {
			log.Printf("record security event: request_id=%s event_type=%s error=%v", input.RequestID, input.EventType, err)
		}
	}
}

func classifySecurityEvent(method, route string, status int) (string, string, string, bool) {
	outcome := "success"
	if status >= http.StatusBadRequest {
		outcome = "failure"
	}
	if status == http.StatusTooManyRequests {
		return "rate_limited", "blocked", method + " " + normalizedRoute(route, "unknown"), true
	}
	if method == http.MethodGet && route == "/api/admin/security-events/export" {
		return "security_export", outcome, "export security events", true
	}
	if method == http.MethodPost && route == "/api/auth/login" {
		return "authentication", outcome, "login", true
	}
	if method == http.MethodPost && route == "/api/auth/register" {
		return "registration", outcome, "register", true
	}
	if strings.HasPrefix(route, "/api/admin/") && method != http.MethodGet && method != http.MethodHead && method != http.MethodOptions {
		return "admin_write", outcome, method + " " + route, true
	}
	return "", "", "", false
}

func normalizedRoute(route, fallback string) string {
	if route != "" {
		return route
	}
	return fmt.Sprint(fallback)
}
