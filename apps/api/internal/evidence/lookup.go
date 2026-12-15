package evidence

import (
	"encoding/json"
	"html"
	"io"
	"net/http"
	"net/url"
	"regexp"
	"strings"
	"time"

	"github.com/gin-gonic/gin"
)

type citationDate struct {
	Parts [][]int `json:"date-parts"`
}
type work struct {
	DOI               string
	Title             []string
	Journal           []string `json:"container-title"`
	Author            []struct{ Given, Family, Name, Suffix string }
	Published, Issued citationDate
	Online            citationDate `json:"published-online"`
	Print             citationDate `json:"published-print"`
}

var markup = regexp.MustCompile(`</?[a-zA-Z][^>]*>`)

func plain(s string) string {
	return strings.Join(strings.Fields(html.UnescapeString(markup.ReplaceAllString(s, ""))), " ")
}
func firstText(values []string) string {
	for _, v := range values {
		if text := plain(v); text != "" {
			return text
		}
	}
	return ""
}
func (w work) metadata() gin.H {
	var authors []string
	for _, a := range w.Author {
		name := plain(a.Name)
		if name == "" {
			name = plain(a.Given + " " + a.Family + " " + a.Suffix)
		}
		if name != "" {
			authors = append(authors, name)
		}
	}
	var year *int
	for _, d := range []citationDate{w.Published, w.Issued, w.Online, w.Print} {
		if len(d.Parts) > 0 && len(d.Parts[0]) > 0 {
			y := d.Parts[0][0]
			if y >= 1000 && y <= time.Now().Year()+1 {
				year = &y
				break
			}
		}
	}
	return gin.H{"doi": strings.ToLower(w.DOI), "title": firstText(w.Title), "authors": strings.Join(authors, "; "), "journal": firstText(w.Journal), "publicationYear": year}
}

func RegisterLookup(admin *gin.RouterGroup) {
	client := &http.Client{Timeout: 8 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}
	admin.GET("/literature/lookup", lookupHandler(client, "https://api.crossref.org/works/"))
}

func lookupHandler(client *http.Client, endpoint string) gin.HandlerFunc {
	return func(c *gin.Context) {
		doi := canonicalDOI(c.Query("doi"))
		if len(doi) > 255 || !doiPattern.MatchString(doi) {
			c.JSON(400, gin.H{"message": "请核对 DOI 格式"})
			return
		}
		req, err := http.NewRequestWithContext(c.Request.Context(), http.MethodGet, endpoint+url.PathEscape(doi), nil)
		if err != nil {
			c.Status(400)
			return
		}
		req.Header.Set("User-Agent", "FungiWiki/1.0 (citation lookup)")
		req.Header.Set("Accept", "application/json")
		unavailable := gin.H{"message": "Crossref 暂时不可用，可重试或手动填写"}
		resp, err := client.Do(req)
		if err != nil {
			c.JSON(502, unavailable)
			return
		}
		defer resp.Body.Close()
		switch resp.StatusCode {
		case 404:
			c.JSON(404, gin.H{"message": "Crossref 未收录此 DOI，请核对或手动填写"})
			return
		case 429:
			c.JSON(429, gin.H{"message": "Crossref 查询频繁，请稍后再试"})
			return
		case 200:
		default:
			c.JSON(502, unavailable)
			return
		}
		var result struct{ Message work }
		if err := json.NewDecoder(io.LimitReader(resp.Body, 4<<20)).Decode(&result); err != nil || !strings.EqualFold(result.Message.DOI, doi) {
			c.JSON(502, unavailable)
			return
		}
		c.JSON(200, result.Message.metadata())
	}
}
