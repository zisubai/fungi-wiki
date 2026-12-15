package site

import (
	"bytes"
	"encoding/base64"
	"encoding/json"
	"errors"
	"image"
	_ "image/jpeg"
	_ "image/png"
	"net/http"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"unicode/utf8"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

type Content struct {
	Brand       string   `json:"brand"`
	Title       string   `json:"title"`
	Accent      string   `json:"accent"`
	Description string   `json:"description"`
	Button      string   `json:"button"`
	Color       string   `json:"color"`
	Logo        string   `json:"logo"`
	Art         string   `json:"art"`
	Reverse     bool     `json:"reverse"`
	Nav         []string `json:"nav"`
	Links       []string `json:"links"`
	Featured    []string `json:"featured"`
}

var color = regexp.MustCompile("^#[0-9a-fA-F]{6}$")
var slug = regexp.MustCompile("^[a-zA-Z0-9_-]{1,120}$")

func picture(s string, limit int) bool {
	if s == "" {
		return true
	}
	header, data, ok := strings.Cut(s, ",")
	if !ok || len(data) > limit*4/3+4 {
		return false
	}
	b, err := base64.StdEncoding.DecodeString(data)
	if err != nil || len(b) > limit {
		return false
	}
	config, format, err := image.DecodeConfig(bytes.NewReader(b))
	return err == nil && header == "data:image/"+format+";base64" && config.Width <= 4096 && config.Height <= 4096
}

func unique(list []string, allowed string) bool {
	seen := map[string]bool{}
	for _, v := range list {
		if seen[v] || !slug.MatchString(v) || (allowed != "" && !strings.Contains(allowed, " "+v+" ")) {
			return false
		}
		seen[v] = true
	}
	return true
}

func (s Content) valid() bool {
	for _, field := range []struct {
		value string
		limit int
	}{{s.Brand, 22}, {s.Title, 20}, {s.Description, 180}, {s.Button, 12}} {
		if strings.TrimSpace(field.value) == "" || utf8.RuneCountInString(field.value) > field.limit {
			return false
		}
	}
	const destinations = " topics recommend pathways designs "
	return utf8.RuneCountInString(s.Accent) <= 12 && color.MatchString(s.Color) &&
		picture(s.Logo, 96*1024) && picture(s.Art, 600*1024) &&
		len(s.Nav) == 5 && unique(s.Nav, destinations+"search ") &&
		len(s.Links) == 4 && unique(s.Links, destinations) &&
		s.Featured != nil && len(s.Featured) <= 4 && unique(s.Featured, "")
}

func Register(api, admin *gin.RouterGroup, pool *pgxpool.Pool) {
	api.GET("/site/stats", func(c *gin.Context) {
		var counts struct {
			Species   int64 `json:"species"`
			Functions int64 `json:"functions"`
			Evidences int64 `json:"evidences"`
			Pathways  int64 `json:"pathways"`
		}
		err := pool.QueryRow(c.Request.Context(), `
            WITH visible AS (SELECT id FROM species WHERE status='published')
            SELECT (SELECT count(*) FROM visible),
                   (SELECT count(DISTINCT sf.function_tag_id) FROM species_functions sf JOIN visible v ON v.id=sf.species_id),
                   (SELECT count(*) FROM evidences e JOIN visible v ON v.id=e.species_id JOIN catalog_sources l ON l.id=e.literature_id WHERE NOT l.is_taxonomy),
                   (SELECT count(*) FROM pathways WHERE status='published')`).
			Scan(&counts.Species, &counts.Functions, &counts.Evidences, &counts.Pathways)
		if err != nil {
			c.JSON(500, gin.H{"message": "数据概览暂不可用"})
			return
		}
		c.Header("Cache-Control", "no-store")
		c.JSON(200, counts)
	})
	api.GET("/site", func(c *gin.Context) {
		c.Header("Cache-Control", "no-store")
		var data json.RawMessage
		err := pool.QueryRow(c.Request.Context(), "SELECT content FROM site_version_content WHERE published ORDER BY id DESC LIMIT 1").Scan(&data)
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(200, nil)
			return
		}
		if err != nil {
			failure(c)
			return
		}
		c.JSON(200, data)
	})
	group := admin.Group("/site", func(c *gin.Context) {
		role := c.GetString("role")
		if role != "admin" && role != "operator" {
			c.AbortWithStatusJSON(403, gin.H{"message": "无编辑权限"})
			return
		}
		c.Header("Cache-Control", "no-store")
	})
	group.GET("", history(pool))
	group.GET("/:id", func(c *gin.Context) {
		id, err := strconv.ParseInt(c.Param("id"), 10, 64)
		if err != nil || id <= 0 {
			c.JSON(404, gin.H{"message": "版本不存在"})
			return
		}
		var content json.RawMessage
		err = pool.QueryRow(c.Request.Context(), "SELECT content FROM site_version_content WHERE id=$1", id).Scan(&content)
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(404, gin.H{"message": "版本不存在"})
			return
		}
		if err != nil {
			failure(c)
			return
		}
		c.JSON(200, content)
	})
	group.POST("", func(c *gin.Context) {
		var input struct {
			Base    int64   `json:"base"`
			Publish bool    `json:"publish"`
			Content Content `json:"content"`
		}
		c.Request.Body = http.MaxBytesReader(c.Writer, c.Request.Body, 1<<20)
		if c.ShouldBindJSON(&input) != nil || !input.Content.valid() {
			c.JSON(400, gin.H{"message": "请检查必填项、图片大小和栏目设置"})
			return
		}
		if input.Publish && c.GetString("role") != "admin" {
			c.JSON(403, gin.H{"message": "仅管理员可发布"})
			return
		}
		ctx := c.Request.Context()
		tx, err := pool.Begin(ctx)
		if err != nil {
			failure(c)
			return
		}
		defer tx.Rollback(ctx)
		// Serialize the version check and append, including the first save.
		if _, err = tx.Exec(ctx, "LOCK TABLE site_versions IN SHARE ROW EXCLUSIVE MODE"); err != nil {
			failure(c)
			return
		}
		var latest int64
		if tx.QueryRow(ctx, "SELECT COALESCE(max(id),0) FROM site_versions").Scan(&latest) != nil {
			failure(c)
			return
		}
		if latest != input.Base {
			c.JSON(409, gin.H{"message": "另一个窗口已保存新版本，请备份当前编辑后刷新"})
			return
		}
		removed := 0
		if len(input.Content.Featured) > 0 {
			var visible, previous []string
			if err := tx.QueryRow(ctx, featuredSQL, input.Content.Featured, latest).Scan(&visible, &previous); err != nil {
				failure(c)
				return
			}
			for _, slug := range input.Content.Featured {
				if !slices.Contains(visible, slug) && !slices.Contains(previous, slug) {
					c.JSON(400, gin.H{"message": "推荐菌种必须已发布"})
					return
				}
			}
			removed = len(input.Content.Featured) - len(visible)
			input.Content.Featured = visible
		}
		var id int64
		err = tx.QueryRow(ctx, insertVersionSQL, input.Content, input.Publish, c.GetString("userID")).Scan(&id)
		if err != nil || tx.Commit(ctx) != nil {
			failure(c)
			return
		}
		c.JSON(201, gin.H{"id": id, "removedFeatured": removed})
	})
}

func failure(c *gin.Context) { c.JSON(500, gin.H{"message": "网站版本读写失败"}) }
