package speciesprofile

import (
	"errors"
	"github.com/gin-gonic/gin"
	"net/http"
)

func RegisterPublicRoutes(group *gin.RouterGroup, repo Repository) {
	group.GET("/:id/profile", func(c *gin.Context) {
		item, err := repo.Get(c.Request.Context(), c.Param("id"))
		if errors.Is(err, ErrNotFound) {
			c.JSON(http.StatusNotFound, gin.H{"message": err.Error()})
			return
		}
		if err != nil {
			c.JSON(http.StatusInternalServerError, gin.H{"message": "internal server error"})
			return
		}
		c.JSON(http.StatusOK, item)
	})
}
