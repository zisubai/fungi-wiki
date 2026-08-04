package config

import (
	"strings"
	"testing"
)

func TestValidateAllowsDevelopmentDefaults(t *testing.T) {
	if err := (Config{Environment: "development"}).Validate(); err != nil {
		t.Fatalf("development configuration should remain convenient: %v", err)
	}
}

func TestValidateRejectsUnsafeProductionConfiguration(t *testing.T) {
	cfg := Config{Environment: "production", JWTSecret: "change-me-before-production", AdminPassword: "admin123456", CORSOrigins: "*"}
	err := cfg.Validate()
	if err == nil || !strings.Contains(err.Error(), "JWT_SECRET") || !strings.Contains(err.Error(), "ADMIN_PASSWORD") || !strings.Contains(err.Error(), "CORS_ALLOWED_ORIGINS") {
		t.Fatalf("expected all unsafe production settings to be reported, got %v", err)
	}
}

func TestValidateAcceptsSecureProductionConfiguration(t *testing.T) {
	cfg := Config{Environment: "production", JWTSecret: "a-secure-random-secret-with-32-characters", AdminPassword: "a-secure-admin-password", CORSOrigins: "https://fungi.example.com,https://admin.fungi.example.com", LoginRateLimit: 10, SearchRateLimit: 120, RecommendationRateLimit: 30, SecurityAuditRetentionDays: 180}
	if err := cfg.Validate(); err != nil {
		t.Fatalf("expected secure production configuration: %v", err)
	}
}

func TestLoadParsesRateLimitsAndFallsBackForInvalidValues(t *testing.T) {
	t.Setenv("LOGIN_RATE_LIMIT_PER_MINUTE", "7")
	t.Setenv("SEARCH_RATE_LIMIT_PER_MINUTE", "invalid")
	t.Setenv("RECOMMENDATION_RATE_LIMIT_PER_MINUTE", "-1")
	t.Setenv("METRICS_ENABLED", "true")
	t.Setenv("SECURITY_AUDIT_RETENTION_DAYS", "90")
	cfg := Load()
	if cfg.LoginRateLimit != 7 || cfg.SearchRateLimit != 120 || cfg.RecommendationRateLimit != 30 || !cfg.MetricsEnabled || cfg.SecurityAuditRetentionDays != 90 {
		t.Fatalf("unexpected rate limits: login=%d search=%d recommendation=%d", cfg.LoginRateLimit, cfg.SearchRateLimit, cfg.RecommendationRateLimit)
	}
}
