package httpserver

import (
	"fmt"
	"net/http"
	"sort"
	"strings"
	"sync"
	"time"

	"github.com/gin-gonic/gin"

	"fungi-wiki/apps/api/internal/securityaudit"
)

type requestMetricKey struct {
	method string
	route  string
	status int
}

type requestMetricValue struct {
	count       uint64
	durationSum float64
}

type metricsRegistry struct {
	mu          sync.RWMutex
	requests    map[requestMetricKey]requestMetricValue
	rateLimited map[string]uint64
	startedAt   time.Time
}

func newMetricsRegistry() *metricsRegistry {
	return &metricsRegistry{requests: make(map[requestMetricKey]requestMetricValue), rateLimited: make(map[string]uint64), startedAt: time.Now()}
}

func (registry *metricsRegistry) observe(method, route string, status int, duration time.Duration, rateLimitScope string) {
	if route == "" {
		route = "unmatched"
	}
	registry.mu.Lock()
	defer registry.mu.Unlock()
	key := requestMetricKey{method: method, route: route, status: status}
	value := registry.requests[key]
	value.count++
	value.durationSum += duration.Seconds()
	registry.requests[key] = value
	if status == http.StatusTooManyRequests && rateLimitScope != "" {
		registry.rateLimited[rateLimitScope]++
	}
}

func metricsMiddleware(registry *metricsRegistry) gin.HandlerFunc {
	return func(ctx *gin.Context) {
		started := time.Now()
		ctx.Next()
		registry.observe(ctx.Request.Method, ctx.FullPath(), ctx.Writer.Status(), time.Since(started), ctx.GetString("rateLimitScope"))
	}
}

func metricsHandler(registry *metricsRegistry) gin.HandlerFunc {
	return func(ctx *gin.Context) {
		ctx.Data(http.StatusOK, "text/plain; version=0.0.4; charset=utf-8", []byte(registry.render()))
	}
}

func (registry *metricsRegistry) render() string {
	registry.mu.RLock()
	defer registry.mu.RUnlock()
	keys := make([]requestMetricKey, 0, len(registry.requests))
	for key := range registry.requests {
		keys = append(keys, key)
	}
	sort.Slice(keys, func(i, j int) bool {
		left, right := keys[i], keys[j]
		return left.method+left.route+fmt.Sprint(left.status) < right.method+right.route+fmt.Sprint(right.status)
	})
	var output strings.Builder
	output.WriteString("# HELP fungi_http_requests_total Total HTTP requests.\n# TYPE fungi_http_requests_total counter\n")
	for _, key := range keys {
		value := registry.requests[key]
		fmt.Fprintf(&output, "fungi_http_requests_total{method=%q,route=%q,status=%q} %d\n", key.method, key.route, fmt.Sprint(key.status), value.count)
	}
	output.WriteString("# HELP fungi_http_request_duration_seconds_sum Total HTTP request duration in seconds.\n# TYPE fungi_http_request_duration_seconds_sum counter\n")
	for _, key := range keys {
		value := registry.requests[key]
		fmt.Fprintf(&output, "fungi_http_request_duration_seconds_sum{method=%q,route=%q,status=%q} %.6f\n", key.method, key.route, fmt.Sprint(key.status), value.durationSum)
	}
	output.WriteString("# HELP fungi_rate_limited_requests_total Requests rejected by rate limiting.\n# TYPE fungi_rate_limited_requests_total counter\n")
	scopes := make([]string, 0, len(registry.rateLimited))
	for scope := range registry.rateLimited {
		scopes = append(scopes, scope)
	}
	sort.Strings(scopes)
	for _, scope := range scopes {
		fmt.Fprintf(&output, "fungi_rate_limited_requests_total{scope=%q} %d\n", scope, registry.rateLimited[scope])
	}
	output.WriteString("# HELP fungi_process_uptime_seconds Process uptime in seconds.\n# TYPE fungi_process_uptime_seconds gauge\n")
	fmt.Fprintf(&output, "fungi_process_uptime_seconds %.0f\n", time.Since(registry.startedAt).Seconds())
	status := securityaudit.CurrentIntegrityStatus()
	integrityValue := -1
	if status.Known {
		integrityValue = 0
		if status.Valid {
			integrityValue = 1
		}
	}
	output.WriteString("# HELP fungi_security_audit_integrity_valid Latest security audit hash-chain result: 1 valid, 0 invalid, -1 unknown.\n# TYPE fungi_security_audit_integrity_valid gauge\n")
	fmt.Fprintf(&output, "fungi_security_audit_integrity_valid %d\n", integrityValue)
	output.WriteString("# HELP fungi_security_audit_integrity_checked_events Events checked during the latest verification.\n# TYPE fungi_security_audit_integrity_checked_events gauge\n")
	fmt.Fprintf(&output, "fungi_security_audit_integrity_checked_events %d\n", status.CheckedEvents)
	output.WriteString("# HELP fungi_security_audit_integrity_last_check_unixtime Unix timestamp of the latest successful verification.\n# TYPE fungi_security_audit_integrity_last_check_unixtime gauge\n")
	fmt.Fprintf(&output, "fungi_security_audit_integrity_last_check_unixtime %d\n", status.CheckedAt.Unix())
	return output.String()
}
