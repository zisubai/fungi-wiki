package smartsearch

import (
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/gin-gonic/gin"
)

func TestInvalidPaperFilters(t *testing.T) {
	router := gin.New()
	RegisterPublicRoutes(router.Group("/api/search"), nil)
	for _, query := range []string{"papers=unknown", "papers=taxonomy&paperQuery=abc", "papers=without&paperQuery=test", "paperQuery=" + strings.Repeat("x", 501)} {
		w := httptest.NewRecorder()
		router.ServeHTTP(w, httptest.NewRequest("GET", "/api/search?"+query, nil))
		if w.Code != 400 {
			t.Errorf("got %d for %s", w.Code, query)
		}
	}
}

func TestNormalizePaperQuery(t *testing.T) {
	for input, want := range map[string]string{" DOI: 10.1000/x ": "10.1000/x", "https://doi.org/10.1000/X": "10.1000/X", "PMID: 123": "123", "doi:": "doi:", "标题": "标题"} {
		if got := normalizePaperQuery(input); got != want {
			t.Errorf("%q: got %q, want %q", input, got, want)
		}
	}
}
