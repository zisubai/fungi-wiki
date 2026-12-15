package evidence

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"testing"

	"github.com/gin-gonic/gin"
)

func TestCrossrefLookup(t *testing.T) {
	upstream := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		switch r.URL.Path {
		case "/works/10.1234/example":
			w.Write([]byte(`{"message":{"DOI":"10.1234/Example","title":["<i>Test</i> &amp; Sample"],"author":[{"given":"Ada","family":"Li"},{"name":"Group"}],"container-title":["Journal"],"published":{"date-parts":[[]]},"issued":{"date-parts":[[2023]]}}}`))
		case "/works/10.1234/missing":
			w.WriteHeader(404)
		case "/works/10.1234/slow":
			w.WriteHeader(429)
		default:
			w.Write([]byte(`{"message":{"DOI":"10.1234/wrong"}}`))
		}
	}))
	defer upstream.Close()
	router := gin.New()
	router.GET("/", lookupHandler(upstream.Client(), upstream.URL+"/works/"))
	for doi, status := range map[string]int{"bad": 400, "https://doi.org/10.1234/Example": 200, "10.1234/missing": 404, "10.1234/slow": 429, "10.1234/mismatch": 502} {
		w := httptest.NewRecorder()
		router.ServeHTTP(w, httptest.NewRequest("GET", "/?doi="+url.QueryEscape(doi), nil))
		if w.Code != status {
			t.Fatalf("%s: %d", doi, w.Code)
		}
		if status == 200 {
			var result map[string]any
			if err := json.Unmarshal(w.Body.Bytes(), &result); err != nil || result["title"] != "Test & Sample" || result["authors"] != "Ada Li; Group" || result["journal"] != "Journal" || result["publicationYear"] != float64(2023) {
				t.Fatal(result, err)
			}
		}
	}
}

func TestLiveCrossref(t *testing.T) {
	if os.Getenv("TEST_CROSSREF") != "1" {
		t.Skip("opt in to a live Crossref request")
	}
	router := gin.New()
	RegisterLookup(router.Group("/api/admin"))
	w := httptest.NewRecorder()
	router.ServeHTTP(w, httptest.NewRequest("GET", "/api/admin/literature/lookup?doi=10.1038%2Fnature12373", nil))
	var result map[string]any
	if err := json.Unmarshal(w.Body.Bytes(), &result); err != nil || w.Code != 200 || result["doi"] != "10.1038/nature12373" || result["journal"] != "Nature" || result["publicationYear"] == nil || result["title"] == "" || result["authors"] == "" {
		t.Fatal(w.Code, err, w.Body.String())
	}
}
