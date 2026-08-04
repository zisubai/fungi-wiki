package securityaudit

import (
	"encoding/csv"
	"net/http"
	"strconv"
	"strings"
	"time"

	"github.com/gin-gonic/gin"
)

func RegisterAdminRoutes(group *gin.RouterGroup, repository Repository) {
	group.GET("/integrity", func(ctx *gin.Context) {
		result, err := repository.VerifyIntegrity(ctx.Request.Context())
		if err != nil {
			ctx.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
			return
		}
		ObserveIntegrity(result)
		ctx.JSON(http.StatusOK, result)
	})
	group.GET("/export", func(ctx *gin.Context) {
		filter := ListFilter{EventType: ctx.Query("eventType"), Outcome: ctx.Query("outcome"), Limit: 100}
		items := make([]Event, 0)
		total := 0
		const maximum = 10000
		for len(items) < maximum {
			filter.Offset = len(items)
			page, err := repository.List(ctx.Request.Context(), filter)
			if err != nil {
				ctx.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
				return
			}
			items = append(items, page.Items...)
			total = page.Total
			if len(page.Items) == 0 || len(items) >= page.Total {
				break
			}
		}
		if len(items) > maximum {
			items = items[:maximum]
		}
		if total > len(items) {
			ctx.Header("X-Export-Truncated", "true")
		}
		ctx.Header("X-Export-Count", strconv.Itoa(len(items)))
		ctx.Header("Content-Disposition", `attachment; filename="security-events-`+time.Now().UTC().Format("20060102")+`.csv"`)
		ctx.Header("Content-Type", "text/csv; charset=utf-8")
		ctx.Status(http.StatusOK)
		_, _ = ctx.Writer.Write([]byte("\xEF\xBB\xBF"))
		writer := csv.NewWriter(ctx.Writer)
		_ = writer.Write([]string{"时间", "事件类型", "结果", "操作", "操作者", "客户端IP", "请求ID"})
		for _, item := range items {
			_ = writer.Write([]string{item.CreatedAt.UTC().Format(time.RFC3339), safeCSV(item.EventType), safeCSV(item.Outcome), safeCSV(item.Action), safeCSV(item.ActorEmail), safeCSV(item.ClientIP), safeCSV(item.RequestID)})
		}
		writer.Flush()
	})
	group.GET("", func(ctx *gin.Context) {
		limit, _ := strconv.Atoi(ctx.Query("limit"))
		offset, _ := strconv.Atoi(ctx.Query("offset"))
		page, err := repository.List(ctx.Request.Context(), ListFilter{EventType: ctx.Query("eventType"), Outcome: ctx.Query("outcome"), Limit: limit, Offset: offset})
		if err != nil {
			ctx.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
			return
		}
		ctx.JSON(http.StatusOK, page)
	})
}

func safeCSV(value string) string {
	trimmed := strings.TrimSpace(value)
	if trimmed != "" && strings.ContainsRune("=+-@", rune(trimmed[0])) {
		return "'" + value
	}
	return value
}
