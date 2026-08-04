package speciesprofile

import (
	"context"
	"github.com/gin-gonic/gin"
	"net/http"
	"net/http/httptest"
	"testing"
)

type fakeRepository struct{ id string }

func (r *fakeRepository) Get(_ context.Context, id string) (Profile, error) {
	r.id = id
	return Profile{SpeciesID: "species-1", CuratedLevel: "featured", TaxonomySummary: "分类信息"}, nil
}

func TestPublicProfileReturnsFeaturedContent(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repo := &fakeRepository{}
	router := gin.New()
	RegisterPublicRoutes(router.Group("/species"), repo)
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/species/yeast/profile", nil))
	if response.Code != http.StatusOK || repo.id != "yeast" {
		t.Fatalf("status=%d id=%s body=%s", response.Code, repo.id, response.Body.String())
	}
}
