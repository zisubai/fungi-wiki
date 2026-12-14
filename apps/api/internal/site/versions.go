package site

import (
	"encoding/json"
	"net/http"
	"strconv"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
)

const historyLimit = 20

// Read an extra row to detect another page. Fetch the editor state in the
// same snapshot as its base version, and never resend images on later pages.
const historySQL = `WITH page AS (
 SELECT s.id, s.published, s.created_at AS "createdAt", u.display_name AS author
 FROM site_versions s LEFT JOIN users u ON u.id = s.author
 WHERE s.id < $1
 ORDER BY s.id DESC LIMIT $2 + 1
)
SELECT json_build_object(
 'history', COALESCE((SELECT json_agg(v ORDER BY id DESC)
                      FROM (SELECT * FROM page ORDER BY id DESC LIMIT $2) v), '[]'),
 'nextBefore', (SELECT id FROM page WHERE (SELECT count(*) FROM page) > $2
                ORDER BY id DESC OFFSET $2 - 1 LIMIT 1),
 'publishedId', (SELECT id FROM site_versions WHERE published ORDER BY id DESC LIMIT 1),
 'content', CASE WHEN $3 THEN (SELECT content FROM site_version_content ORDER BY id DESC LIMIT 1) END
)`

func history(pool *pgxpool.Pool) gin.HandlerFunc {
	return func(c *gin.Context) {
		before := int64(1<<63 - 1)
		raw, more := c.GetQuery("before")
		if more {
			var err error
			before, err = strconv.ParseInt(raw, 10, 64)
			if err != nil || before <= 0 {
				c.JSON(http.StatusBadRequest, gin.H{"message": "无效的历史版本游标"})
				return
			}
		}
		var state json.RawMessage
		if err := pool.QueryRow(c.Request.Context(), historySQL, before, historyLimit, !more).Scan(&state); err != nil {
			failure(c)
			return
		}
		c.JSON(http.StatusOK, state)
	}
}

// A recommendation may have been archived since the editor opened. Only
// remove stale entries inherited from the base, never accept new invalid slugs.
const featuredSQL = `SELECT
 ARRAY(SELECT f.slug FROM unnest($1::text[]) WITH ORDINALITY f(slug, pos)
       JOIN species s ON s.slug = f.slug AND s.status = 'published' ORDER BY f.pos),
 ARRAY(SELECT jsonb_array_elements_text(content->'featured') FROM site_versions WHERE id = $2)`

const insertVersionSQL = `INSERT INTO site_versions(content, published, author, logo_digest, art_digest)
 SELECT data - 'logo' - 'art', $2, $3, site_image_ref(data->>'logo'), site_image_ref(data->>'art')
 FROM (SELECT $1::jsonb AS data) v RETURNING id`
