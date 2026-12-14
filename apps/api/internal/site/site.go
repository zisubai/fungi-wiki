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
	api.GET("/site", func(c *gin.Context) {
		var data json.RawMessage
		err := pool.QueryRow(c.Request.Context(), "SELECT content FROM site_versions WHERE published ORDER BY id DESC LIMIT 1").Scan(&data)
		if errors.Is(err, pgx.ErrNoRows) {
			c.JSON(200, nil)
			return
		}
		if err != nil {
			failure(c)
			return
		}
		c.Header("Cache-Control", "no-store")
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
	group.GET("", func(c *gin.Context) {
		var state json.RawMessage
		err := pool.QueryRow(c.Request.Context(), `SELECT json_build_object(
 'content',(SELECT content FROM site_versions ORDER BY id DESC LIMIT 1),
 'history',COALESCE((SELECT json_agg(v ORDER BY id DESC) FROM
 (SELECT s.id,s.published,s.created_at AS "createdAt",u.display_name AS author
 FROM site_versions s LEFT JOIN users u ON u.id=s.author ORDER BY s.id DESC) v),'[]'))`).Scan(&state)
		if err != nil {
			failure(c)
			return
		}
		c.JSON(200, state)
	})
	group.GET("/:id", func(c *gin.Context) {
		var content json.RawMessage
		err := pool.QueryRow(c.Request.Context(), "SELECT content FROM site_versions WHERE id::text=$1", c.Param("id")).Scan(&content)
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
		if len(input.Content.Featured) > 0 {
			var count int
			if tx.QueryRow(ctx, "SELECT count(*) FROM species WHERE status='published' AND slug=ANY($1::text[])", input.Content.Featured).Scan(&count) != nil {
				failure(c)
				return
			}
			if count != len(input.Content.Featured) {
				c.JSON(400, gin.H{"message": "推荐菌种必须已发布"})
				return
			}
		}
		var id int64
		err = tx.QueryRow(ctx, "INSERT INTO site_versions(content,published,author) VALUES($1,$2,$3) RETURNING id", input.Content, input.Publish, c.GetString("userID")).Scan(&id)
		if err != nil || tx.Commit(ctx) != nil {
			failure(c)
			return
		}
		c.JSON(201, gin.H{"id": id})
	})
}

func failure(c *gin.Context) { c.JSON(500, gin.H{"message": "网站版本读写失败"}) }
