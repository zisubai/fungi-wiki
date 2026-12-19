package httpserver

import (
	"crypto/rand"
	"encoding/hex"
	"fmt"
	"net/http"
	"regexp"
	"strings"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"

	"fungi-wiki/apps/api/internal/applicationcase"
	"fungi-wiki/apps/api/internal/audit"
	"fungi-wiki/apps/api/internal/auth"
	"fungi-wiki/apps/api/internal/config"
	"fungi-wiki/apps/api/internal/culturecondition"
	"fungi-wiki/apps/api/internal/dataquality"
	"fungi-wiki/apps/api/internal/designproject"
	"fungi-wiki/apps/api/internal/embedding"
	"fungi-wiki/apps/api/internal/evidence"
	"fungi-wiki/apps/api/internal/functiontag"
	"fungi-wiki/apps/api/internal/health"
	"fungi-wiki/apps/api/internal/importjob"
	"fungi-wiki/apps/api/internal/pathway"
	"fungi-wiki/apps/api/internal/recommendation"
	"fungi-wiki/apps/api/internal/searchanalytics"
	"fungi-wiki/apps/api/internal/securityaudit"
	"fungi-wiki/apps/api/internal/site"
	"fungi-wiki/apps/api/internal/smartsearch"
	"fungi-wiki/apps/api/internal/species"
	"fungi-wiki/apps/api/internal/speciesalias"
	"fungi-wiki/apps/api/internal/speciesfunction"
	"fungi-wiki/apps/api/internal/speciesprofile"
	"fungi-wiki/apps/api/internal/speciesversion"
)

func NewRouter(cfg config.Config, pool *pgxpool.Pool) (*gin.Engine, error) {
	router := gin.New()
	securityAuditRepo := securityaudit.NewPostgresRepository(pool)
	trustedProxies := splitCommaSeparated(cfg.TrustedProxies)
	if err := router.SetTrustedProxies(trustedProxies); err != nil {
		return nil, fmt.Errorf("configure trusted proxies: %w", err)
	}
	middlewares := []gin.HandlerFunc{requestIDMiddleware(), securityHeadersMiddleware(), requestLoggerMiddleware(), gin.Recovery(), corsMiddleware(cfg.CORSOrigins)}
	var metricRegistry *metricsRegistry
	if cfg.MetricsEnabled {
		metricRegistry = newMetricsRegistry()
		middlewares = append(middlewares, metricsMiddleware(metricRegistry))
	}
	middlewares = append(middlewares, securityAuditMiddleware(securityAuditRepo), rateLimitMiddleware(newFixedWindowLimiter(), cfg.LoginRateLimit, cfg.SearchRateLimit, cfg.RecommendationRateLimit))
	router.Use(middlewares...)

	router.GET("/healthz", health.Handle(cfg))
	router.GET("/readyz", health.Ready(cfg, pool))
	if cfg.MetricsEnabled {
		router.GET("/metrics", metricsHandler(metricRegistry))
	}

	speciesRepo := species.NewPostgresRepository(pool)
	functionTagRepo := functiontag.NewPostgresRepository(pool)
	speciesFunctionRepo := speciesfunction.NewPostgresRepository(pool)
	cultureRepo := culturecondition.NewPostgresRepository(pool)
	evidenceRepo := evidence.NewPostgresRepository(pool)
	auditRepo := audit.NewPostgresRepository(pool)
	importRepo := importjob.NewPostgresRepository(pool)
	pathwayRepo := pathway.NewPostgresRepository(pool)
	profileRepo := speciesprofile.NewPostgresRepository(pool)
	authRepo := auth.NewPostgresRepository(pool)
	tokenService := auth.NewTokenService(cfg.JWTSecret)
	searchAnalyticsRepo := searchanalytics.NewPostgresRepository(pool)
	speciesAliasRepo := speciesalias.NewPostgresRepository(pool)
	recommendationRepo := recommendation.NewPostgresRepository(pool)
	dataQualityRepo := dataquality.NewPostgresRepository(pool)
	designProjectRepo := designproject.NewPostgresRepository(pool)
	applicationCaseRepo := applicationcase.NewPostgresRepository(pool)
	speciesVersionRepo := speciesversion.NewPostgresRepository(pool)
	embeddingProvider := embedding.NewClient(cfg.EmbeddingURL, cfg.EmbeddingKey, cfg.EmbeddingModel)
	searchRepo := smartsearch.NewRepository(pool, embeddingProvider)

	api := router.Group("/api")
	{
		auth.RegisterRoutes(api.Group("/auth"), authRepo, tokenService)
		species.RegisterPublicRoutes(api.Group("/species"), speciesRepo)
		publishedSpecies := api.Group("/species", publishedSpeciesOnly(pool))
		speciesfunction.RegisterPublicRoutes(publishedSpecies, speciesFunctionRepo)
		culturecondition.RegisterPublicRoutes(publishedSpecies, cultureRepo)
		evidence.RegisterPublicRoutes(publishedSpecies, evidenceRepo)
		speciesalias.RegisterPublicRoutes(publishedSpecies, speciesAliasRepo)
		applicationcase.RegisterPublicRoutes(publishedSpecies, applicationCaseRepo)
		speciesprofile.RegisterPublicRoutes(publishedSpecies, profileRepo)
		functiontag.RegisterPublicRoutes(api.Group("/function-tags"), functionTagRepo)
		pathway.RegisterPublicRoutes(api.Group("/pathways"), pathwayRepo)
		recommendation.RegisterPublicRoutes(api.Group("/recommendations"), recommendationRepo)
		recommendation.RegisterFeedbackRoutes(api.Group("/recommendations"), recommendationRepo)
		smartsearch.RegisterPublicRoutes(api.Group("/search", auth.OptionalAuthenticate(tokenService)), searchRepo)
		smartsearch.RegisterUserRoutes(api.Group("/me", auth.Authenticate(tokenService)), searchRepo)
		designproject.RegisterUserRoutes(api.Group("/me/design-projects", auth.Authenticate(tokenService)), designProjectRepo)
		designproject.RegisterReadingRoutes(api.Group("/me/reading", auth.Authenticate(tokenService)), pool)
		pathway.RegisterProjectRoutes(api.Group("/me/design-projects", auth.Authenticate(tokenService)), pathwayRepo)

		admin := api.Group("/admin", auth.Authenticate(tokenService), auth.AuthorizeAdmin())
		{
			site.Register(api, admin, pool)
			species.RegisterAdminRoutes(admin.Group("/species"), speciesRepo)
			speciesfunction.RegisterAdminRoutes(admin.Group("/species"), speciesFunctionRepo)
			culturecondition.RegisterAdminRoutes(admin.Group("/species"), cultureRepo)
			evidence.RegisterAdminRoutes(admin.Group("/species"), evidenceRepo)
			evidence.RegisterLookup(admin)
			evidence.RegisterAbstract(admin, cfg.AbstractURL, cfg.AbstractKey, cfg.AbstractModel)
			speciesalias.RegisterAdminRoutes(admin.Group("/species"), speciesAliasRepo)
			applicationcase.RegisterAdminRoutes(admin.Group("/species"), applicationCaseRepo)
			speciesversion.RegisterAdminRoutes(admin.Group("/species"), speciesVersionRepo)
			functiontag.RegisterAdminRoutes(admin.Group("/function-tags"), functionTagRepo)
			pathway.RegisterAdminRoutes(admin.Group("/pathways"), pathwayRepo)
			audit.RegisterAdminRoutes(admin.Group("/audits"), auditRepo)
			importjob.RegisterAdminRoutes(admin.Group("/imports"), importRepo)
			auth.RegisterAdminRoutes(admin.Group("/users"), authRepo)
			searchanalytics.RegisterAdminRoutes(admin.Group("/search-analytics"), searchAnalyticsRepo)
			recommendation.RegisterAdminRoutes(admin.Group("/recommendations"), recommendationRepo)
			dataquality.RegisterAdminRoutes(admin.Group("/data-quality"), dataQualityRepo)
			smartsearch.RegisterAdminRoutes(admin.Group("/search-config"), searchRepo)
			securityaudit.RegisterAdminRoutes(admin.Group("/security-events"), securityAuditRepo)
		}
	}

	return router, nil
}

func splitCommaSeparated(value string) []string {
	var items []string
	for _, item := range strings.Split(value, ",") {
		if item = strings.TrimSpace(item); item != "" {
			items = append(items, item)
		}
	}
	return items
}

var requestIDPattern = regexp.MustCompile(`^[A-Za-z0-9_-]{1,128}$`)

func requestIDMiddleware() gin.HandlerFunc {
	return func(ctx *gin.Context) {
		requestID := ctx.GetHeader("X-Request-ID")
		if !requestIDPattern.MatchString(requestID) {
			buffer := make([]byte, 16)
			if _, err := rand.Read(buffer); err != nil {
				requestID = "request-id-unavailable"
			} else {
				requestID = hex.EncodeToString(buffer)
			}
		}
		ctx.Set("requestID", requestID)
		ctx.Header("X-Request-ID", requestID)
		ctx.Next()
	}
}

func securityHeadersMiddleware() gin.HandlerFunc {
	return func(ctx *gin.Context) {
		ctx.Header("X-Content-Type-Options", "nosniff")
		ctx.Header("X-Frame-Options", "DENY")
		ctx.Header("Referrer-Policy", "no-referrer")
		ctx.Header("Permissions-Policy", "camera=(), microphone=(), geolocation=()")
		ctx.Next()
	}
}

func requestLoggerMiddleware() gin.HandlerFunc {
	return gin.LoggerWithFormatter(func(params gin.LogFormatterParams) string {
		requestID, _ := params.Keys["requestID"].(string)
		return fmt.Sprintf("request_id=%s method=%s path=%s status=%d latency=%s client_ip=%s error=%q\n",
			requestID,
			params.Method,
			params.Path,
			params.StatusCode,
			params.Latency,
			params.ClientIP,
			params.ErrorMessage,
		)
	})
}

func publishedSpeciesOnly(pool *pgxpool.Pool) gin.HandlerFunc {
	return func(ctx *gin.Context) {
		var exists bool
		err := pool.QueryRow(ctx.Request.Context(), `SELECT EXISTS(SELECT 1 FROM species WHERE (id::text = $1 OR slug = $1) AND status = 'published')`, ctx.Param("id")).Scan(&exists)
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
			return
		}
		if !exists {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"message": "species not found"})
			return
		}
		ctx.Next()
	}
}

func corsMiddleware(origins string) gin.HandlerFunc {
	allowedOrigins := make(map[string]struct{})
	for _, origin := range strings.Split(origins, ",") {
		if origin = strings.TrimSpace(origin); origin != "" {
			allowedOrigins[origin] = struct{}{}
		}
	}
	return func(ctx *gin.Context) {
		origin := ctx.GetHeader("Origin")
		if origin != "" {
			_, allowed := allowedOrigins[origin]
			_, wildcard := allowedOrigins["*"]
			if !allowed && !wildcard {
				if ctx.Request.Method == http.MethodOptions {
					ctx.AbortWithStatus(http.StatusForbidden)
					return
				}
				ctx.Next()
				return
			}
			ctx.Header("Access-Control-Allow-Origin", origin)
			ctx.Header("Vary", "Origin")
		}
		ctx.Header("Access-Control-Allow-Methods", "GET,POST,PUT,PATCH,DELETE,OPTIONS")
		ctx.Header("Access-Control-Allow-Headers", "Authorization,Content-Type,X-Request-ID")
		ctx.Header("Access-Control-Expose-Headers", "X-Request-ID")

		if ctx.Request.Method == http.MethodOptions {
			ctx.AbortWithStatus(http.StatusNoContent)
			return
		}

		ctx.Next()
	}
}
