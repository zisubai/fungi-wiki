package designproject

import (
	"errors"
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

type readingItem struct {
	ID        string `json:"id"`
	ProjectID string `json:"projectId"`
	Kind      string `json:"kind"`
	TargetID  string `json:"targetId"`
	Title     string `json:"title"`
	Locator   string `json:"locator"`
	Note      string `json:"note"`
}

// The caller mounts this group behind authentication. Recheck ownership and
// publication on each request, including bookmarks created before an archive.
func RegisterReadingRoutes(group *gin.RouterGroup, pool *pgxpool.Pool) {
	group.GET("/source/:kind/:id", func(c *gin.Context) {
		var title string
		err := pool.QueryRow(c.Request.Context(), `SELECT title FROM public_reading_sources WHERE kind=$1 AND target_id::text=$2`, c.Param("kind"), c.Param("id")).Scan(&title)
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(404, gin.H{"message": "资料不存在或已下架"})
			return
		}
		if err != nil {
			respondError(c, err)
			return
		}
		c.JSON(200, gin.H{"title": title})
	})
	group.GET("", func(c *gin.Context) {
		rows, err := pool.Query(c.Request.Context(), `
    SELECT r.id::text,r.project_id::text,v.kind,v.target_id::text,v.title,v.locator,r.note
    FROM project_reading r JOIN design_projects p ON p.id=r.project_id
    JOIN public_reading_sources v ON
      (v.kind='species' AND v.target_id=r.species_id) OR
      (v.kind='evidence' AND v.target_id=r.evidence_id) OR
      (v.kind='pathway' AND v.target_id=r.pathway_id)
    WHERE p.owner_id=$1::uuid ORDER BY r.created_at DESC`, c.GetString("userID"))
		if err != nil {
			respondError(c, err)
			return
		}
		items, err := pgx.CollectRows(rows, pgx.RowToStructByPos[readingItem])
		if err != nil {
			respondError(c, err)
			return
		}
		c.Header("Cache-Control", "private, no-store")
		c.JSON(200, gin.H{"items": items})
	})
	group.POST("/:projectId", func(c *gin.Context) {
		var in struct {
			Kind     string `json:"kind" binding:"required,oneof=species evidence pathway"`
			TargetID string `json:"targetId" binding:"required,uuid"`
		}
		if c.ShouldBindJSON(&in) != nil {
			c.JSON(400, gin.H{"message": "请选择有效资料"})
			return
		}
		tag, err := pool.Exec(c.Request.Context(), `
    INSERT INTO project_reading(project_id,species_id,evidence_id,pathway_id)
    SELECT p.id, CASE WHEN v.kind='species' THEN v.target_id END,
        CASE WHEN v.kind='evidence' THEN v.target_id END, CASE WHEN v.kind='pathway' THEN v.target_id END
    FROM design_projects p JOIN public_reading_sources v ON v.kind=$3 AND v.target_id=$4::uuid
    WHERE p.id::text=$1 AND p.owner_id=$2::uuid AND p.status='draft'
    ON CONFLICT DO NOTHING`, c.Param("projectId"), c.GetString("userID"), in.Kind, in.TargetID)
		if err != nil {
			respondError(c, err)
			return
		}
		if tag.RowsAffected() == 0 {
			c.JSON(409, gin.H{"message": "资料已添加，或项目、资料已不可用。请刷新后查看。"})
			return
		}
		c.Status(http.StatusNoContent)
	})
	group.PATCH("/:id", func(c *gin.Context) {
		var in struct {
			Note *string `json:"note" binding:"required,max=4000"`
		}
		if c.ShouldBindJSON(&in) != nil {
			c.JSON(400, gin.H{"message": "笔记最多 4000 字"})
			return
		}
		tag, err := pool.Exec(c.Request.Context(), `UPDATE project_reading r SET note=$3
    FROM design_projects p WHERE r.project_id=p.id AND r.id::text=$1 AND p.owner_id=$2::uuid AND p.status='draft'`, c.Param("id"), c.GetString("userID"), *in.Note)
		readingResult(c, tag.RowsAffected(), err)
	})
	group.DELETE("/:id", func(c *gin.Context) {
		tag, err := pool.Exec(c.Request.Context(), `DELETE FROM project_reading r USING design_projects p
    WHERE r.project_id=p.id AND r.id::text=$1 AND p.owner_id=$2::uuid AND p.status='draft'`, c.Param("id"), c.GetString("userID"))
		readingResult(c, tag.RowsAffected(), err)
	})
}

func readingResult(c *gin.Context, n int64, err error) {
	if err != nil {
		respondError(c, err)
		return
	}
	if n == 0 {
		respondError(c, ErrNotFound)
		return
	}
	c.Status(http.StatusNoContent)
}
