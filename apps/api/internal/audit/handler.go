package audit

import (
	"errors"
	"fungi-wiki/apps/api/internal/evidence"
	"github.com/gin-gonic/gin"
	"strings"
)

type Handler struct{ repo Repository }

func RegisterAdminRoutes(r *gin.RouterGroup, x Repository) {
	h := &Handler{x}
	r.GET("", h.list)
	r.POST("/species/:id/submit", h.submit)
	r.POST("/pathways/:id/submit", h.submitPathway)
	r.POST("/:id/approve", h.approve)
	r.POST("/:id/reject", h.reject)
}
func (h *Handler) submitPathway(c *gin.Context) {
	x, e := h.repo.SubmitPathway(c.Request.Context(), c.Param("id"), c.GetString("userID"))
	if e != nil {
		fail(c, e)
		return
	}
	c.JSON(201, x)
}
func (h *Handler) list(c *gin.Context) {
	xs, e := h.repo.List(c.Request.Context(), c.Query("status"))
	if e != nil {
		fail(c, e)
		return
	}
	c.JSON(200, gin.H{"items": xs})
}
func (h *Handler) submit(c *gin.Context) {
	x, e := h.repo.Submit(c.Request.Context(), c.Param("id"), c.GetString("userID"))
	if e != nil {
		fail(c, e)
		return
	}
	c.JSON(201, x)
}
func (h *Handler) review(c *gin.Context, ok bool) {
	var in ReviewInput
	if e := c.ShouldBindJSON(&in); e != nil {
		c.JSON(400, gin.H{"message": e.Error()})
		return
	}
	if !ok && strings.TrimSpace(in.Comment) == "" {
		c.JSON(400, gin.H{"message": "reject comment is required"})
		return
	}
	x, e := h.repo.Review(c.Request.Context(), c.Param("id"), c.GetString("userID"), ok, in.Comment)
	if e != nil {
		fail(c, e)
		return
	}
	c.JSON(200, x)
}
func (h *Handler) approve(c *gin.Context) { h.review(c, true) }
func (h *Handler) reject(c *gin.Context)  { h.review(c, false) }
func fail(c *gin.Context, e error) {
	var qualityErr *QualityGateError
	switch {
	case errors.Is(e, ErrNotFound), errors.Is(e, ErrSpeciesNotFound), errors.Is(e, ErrPathwayNotFound):
		c.JSON(404, gin.H{"message": e.Error()})
	case errors.Is(e, ErrInvalidState), errors.Is(e, evidence.ErrConflict), errors.Is(e, evidence.ErrDuplicate):
		c.JSON(409, gin.H{"message": e.Error()})
	case errors.As(e, &qualityErr):
		c.JSON(422, gin.H{"message": qualityErr.Error(), "score": qualityErr.Score, "missing": qualityErr.Missing})
	default:
		c.JSON(500, gin.H{"message": "internal server error"})
	}
}
