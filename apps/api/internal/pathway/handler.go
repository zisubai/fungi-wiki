package pathway

import (
	"errors"
	"net/http"

	"github.com/gin-gonic/gin"
)

type Handler struct{ repository Repository }

func RegisterPublicRoutes(group *gin.RouterGroup, repository Repository) {
	handler := &Handler{repository}
	group.GET("", handler.listPublic)
	group.GET("/:id", handler.getPublic)
}
func RegisterAdminRoutes(group *gin.RouterGroup, repository Repository) {
	handler := &Handler{repository}
	group.GET("", handler.listAdmin)
	group.GET("/:id", handler.getAdmin)
	group.POST("", handler.create)
	group.PUT("/:id", handler.update)
	group.DELETE("/:id", handler.delete)
}
func RegisterProjectRoutes(group *gin.RouterGroup, repository Repository) {
	handler := &Handler{repository}
	group.GET("/:projectId/pathways", handler.listProject)
	group.PUT("/:projectId/pathways", handler.linkProject)
	group.DELETE("/:projectId/pathways/:pathwayId", handler.unlinkProject)
}

func (h *Handler) listPublic(ctx *gin.Context) { h.list(ctx, true) }
func (h *Handler) listAdmin(ctx *gin.Context)  { h.list(ctx, false) }
func (h *Handler) list(ctx *gin.Context, published bool) {
	items, err := h.repository.List(ctx.Request.Context(), ctx.Query("q"), published)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, gin.H{"items": items})
}
func (h *Handler) getPublic(ctx *gin.Context) { h.get(ctx, true) }
func (h *Handler) getAdmin(ctx *gin.Context)  { h.get(ctx, false) }
func (h *Handler) get(ctx *gin.Context, published bool) {
	item, err := h.repository.Get(ctx.Request.Context(), ctx.Param("id"), published)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, item)
}
func (h *Handler) create(ctx *gin.Context) {
	var input Input
	if err := ctx.ShouldBindJSON(&input); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": err.Error()})
		return
	}
	item, err := h.repository.Create(ctx.Request.Context(), input)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusCreated, item)
}
func (h *Handler) update(ctx *gin.Context) {
	var input Input
	if err := ctx.ShouldBindJSON(&input); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": err.Error()})
		return
	}
	item, err := h.repository.Update(ctx.Request.Context(), ctx.Param("id"), input)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, item)
}
func (h *Handler) delete(ctx *gin.Context) {
	if err := h.repository.Delete(ctx.Request.Context(), ctx.Param("id")); err != nil {
		respondError(ctx, err)
		return
	}
	ctx.Status(http.StatusNoContent)
}
func (h *Handler) listProject(ctx *gin.Context) {
	items, err := h.repository.ListProject(ctx.Request.Context(), ctx.GetString("userID"), ctx.Param("projectId"))
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, gin.H{"items": items})
}
func (h *Handler) linkProject(ctx *gin.Context) {
	var input LinkInput
	if err := ctx.ShouldBindJSON(&input); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": err.Error()})
		return
	}
	item, err := h.repository.LinkProject(ctx.Request.Context(), ctx.GetString("userID"), ctx.Param("projectId"), input)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, item)
}
func (h *Handler) unlinkProject(ctx *gin.Context) {
	if err := h.repository.UnlinkProject(ctx.Request.Context(), ctx.GetString("userID"), ctx.Param("projectId"), ctx.Param("pathwayId")); err != nil {
		respondError(ctx, err)
		return
	}
	ctx.Status(http.StatusNoContent)
}
func respondError(ctx *gin.Context, err error) {
	switch {
	case errors.Is(err, ErrNotFound), errors.Is(err, ErrProjectNotFound):
		ctx.JSON(http.StatusNotFound, gin.H{"message": err.Error()})
	case errors.Is(err, ErrDuplicateCode), errors.Is(err, ErrLinked):
		ctx.JSON(http.StatusConflict, gin.H{"message": err.Error()})
	default:
		ctx.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
	}
}
