package designproject

import (
	"errors"
	"net/http"

	"github.com/gin-gonic/gin"
)

type Handler struct{ repository Repository }

func RegisterUserRoutes(group *gin.RouterGroup, repository Repository) {
	handler := &Handler{repository: repository}
	group.GET("", handler.list)
	group.POST("", handler.create)
	group.PUT("/:projectId", handler.update)
	group.DELETE("/:projectId", handler.delete)
}

func (handler *Handler) list(ctx *gin.Context) {
	projects, err := handler.repository.List(ctx.Request.Context(), ctx.GetString("userID"))
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, gin.H{"items": projects})
}

func (handler *Handler) create(ctx *gin.Context) {
	var input Input
	if err := ctx.ShouldBindJSON(&input); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": err.Error()})
		return
	}
	project, err := handler.repository.Create(ctx.Request.Context(), ctx.GetString("userID"), input)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusCreated, project)
}

func (handler *Handler) update(ctx *gin.Context) {
	var input Input
	if err := ctx.ShouldBindJSON(&input); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"message": err.Error()})
		return
	}
	project, err := handler.repository.Update(ctx.Request.Context(), ctx.GetString("userID"), ctx.Param("projectId"), input)
	if err != nil {
		respondError(ctx, err)
		return
	}
	ctx.JSON(http.StatusOK, project)
}

func (handler *Handler) delete(ctx *gin.Context) {
	if err := handler.repository.Delete(ctx.Request.Context(), ctx.GetString("userID"), ctx.Param("projectId")); err != nil {
		respondError(ctx, err)
		return
	}
	ctx.Status(http.StatusNoContent)
}

func respondError(ctx *gin.Context, err error) {
	if errors.Is(err, ErrNotFound) {
		ctx.JSON(http.StatusNotFound, gin.H{"message": err.Error()})
		return
	}
	if errors.Is(err, ErrInvalidChassis) {
		ctx.JSON(http.StatusUnprocessableEntity, gin.H{"message": err.Error()})
		return
	}
	ctx.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
}
