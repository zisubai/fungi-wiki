package config

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

type Config struct {
	AbstractURL                string
	AbstractKey                string
	AbstractModel              string
	Environment                string
	AppName                    string
	HTTPAddr                   string
	DatabaseURL                string
	JWTSecret                  string
	AdminEmail                 string
	AdminPassword              string
	CORSOrigins                string
	TrustedProxies             string
	EmbeddingURL               string
	EmbeddingKey               string
	EmbeddingModel             string
	LoginRateLimit             int
	SearchRateLimit            int
	RecommendationRateLimit    int
	MetricsEnabled             bool
	SecurityAuditRetentionDays int
}

func Load() Config {
	return Config{
		AbstractURL:                strings.TrimSpace(os.Getenv("ABSTRACT_API_URL")),
		AbstractKey:                strings.TrimSpace(os.Getenv("ABSTRACT_API_KEY")),
		AbstractModel:              strings.TrimSpace(os.Getenv("ABSTRACT_MODEL")),
		Environment:                getEnv("APP_ENV", "development"),
		AppName:                    getEnv("APP_NAME", "fungi-wiki-api"),
		HTTPAddr:                   getEnv("HTTP_ADDR", ":8080"),
		DatabaseURL:                getEnv("DATABASE_URL", "postgres://fungi:fungi@localhost:55432/fungi_wiki?sslmode=disable"),
		JWTSecret:                  getEnv("JWT_SECRET", "dev-only-change-this-secret"),
		AdminEmail:                 getEnv("ADMIN_EMAIL", "admin@fungi.local"),
		AdminPassword:              getEnv("ADMIN_PASSWORD", "admin123456"),
		CORSOrigins:                getEnv("CORS_ALLOWED_ORIGINS", "http://localhost:5173,http://localhost:5174"),
		TrustedProxies:             getEnv("TRUSTED_PROXIES", "127.0.0.1,::1"),
		EmbeddingURL:               getEnv("EMBEDDING_API_URL", ""),
		EmbeddingKey:               getEnv("EMBEDDING_API_KEY", ""),
		EmbeddingModel:             getEnv("EMBEDDING_MODEL", "text-embedding-3-small"),
		LoginRateLimit:             getEnvInt("LOGIN_RATE_LIMIT_PER_MINUTE", 10),
		SearchRateLimit:            getEnvInt("SEARCH_RATE_LIMIT_PER_MINUTE", 120),
		RecommendationRateLimit:    getEnvInt("RECOMMENDATION_RATE_LIMIT_PER_MINUTE", 30),
		MetricsEnabled:             getEnvBool("METRICS_ENABLED", false),
		SecurityAuditRetentionDays: getEnvInt("SECURITY_AUDIT_RETENTION_DAYS", 180),
	}
}

func getEnvBool(key string, fallback bool) bool {
	value := strings.TrimSpace(os.Getenv(key))
	if value == "" {
		return fallback
	}
	parsed, err := strconv.ParseBool(value)
	if err != nil {
		return fallback
	}
	return parsed
}

func getEnvInt(key string, fallback int) int {
	value := strings.TrimSpace(os.Getenv(key))
	parsed, err := strconv.Atoi(value)
	if err != nil || parsed < 0 {
		return fallback
	}
	return parsed
}

func (c Config) Validate() error {
	if !strings.EqualFold(strings.TrimSpace(c.Environment), "production") {
		return nil
	}
	problems := make([]string, 0)
	if len(c.JWTSecret) < 32 || c.JWTSecret == "dev-only-change-this-secret" || c.JWTSecret == "change-me-before-production" {
		problems = append(problems, "JWT_SECRET must contain at least 32 characters and must not use a development default")
	}
	if len(c.AdminPassword) < 12 || c.AdminPassword == "admin123456" {
		problems = append(problems, "ADMIN_PASSWORD must contain at least 12 characters and must not use the development default")
	}
	origins := strings.TrimSpace(c.CORSOrigins)
	if origins == "" || origins == "*" {
		problems = append(problems, "CORS_ALLOWED_ORIGINS must list explicit origins")
	}
	if c.LoginRateLimit <= 0 || c.SearchRateLimit <= 0 || c.RecommendationRateLimit <= 0 {
		problems = append(problems, "production rate limits must be greater than zero")
	}
	if c.SecurityAuditRetentionDays <= 0 {
		problems = append(problems, "SECURITY_AUDIT_RETENTION_DAYS must be greater than zero in production")
	}
	if len(problems) > 0 {
		return fmt.Errorf("invalid production configuration: %s", strings.Join(problems, "; "))
	}
	return nil
}

func getEnv(key string, fallback string) string {
	value := os.Getenv(key)
	if value == "" {
		return fallback
	}
	return value
}
