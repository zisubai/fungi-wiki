package pathway

import (
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/gin-gonic/gin"
)

type fakeRepository struct {
	publishedOnly bool
	ownerID       string
	input         LinkInput
}

func (repository *fakeRepository) List(context.Context, string, bool) ([]Pathway, error) {
	return []Pathway{{ID: "p1", Code: "glycolysis", Name: "糖酵解途径", Status: "published"}}, nil
}
func (repository *fakeRepository) Get(_ context.Context, _ string, published bool) (Pathway, error) {
	repository.publishedOnly = published
	return Pathway{ID: "p1", Code: "glycolysis", Status: "published"}, nil
}
func (repository *fakeRepository) Create(context.Context, Input) (Pathway, error) {
	return Pathway{}, nil
}
func (repository *fakeRepository) Update(context.Context, string, Input) (Pathway, error) {
	return Pathway{}, nil
}
func (repository *fakeRepository) Delete(context.Context, string) error { return nil }
func (repository *fakeRepository) ListProject(context.Context, string, string) ([]ProjectLink, error) {
	return []ProjectLink{}, nil
}
func (repository *fakeRepository) LinkProject(_ context.Context, ownerID, _ string, input LinkInput) (ProjectLink, error) {
	repository.ownerID, repository.input = ownerID, input
	return ProjectLink{Pathway: Pathway{ID: input.PathwayID}, Role: input.Role}, nil
}
func (repository *fakeRepository) UnlinkProject(context.Context, string, string, string) error {
	return nil
}

func TestPublicPathwayGetRequiresPublishedRecord(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repository := &fakeRepository{}
	router := gin.New()
	RegisterPublicRoutes(router.Group("/pathways"), repository)
	response := httptest.NewRecorder()
	router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/pathways/glycolysis", nil))
	if response.Code != http.StatusOK || !repository.publishedOnly {
		t.Fatalf("status=%d publishedOnly=%v", response.Code, repository.publishedOnly)
	}
}

func TestLinkPathwayUsesAuthenticatedProjectOwner(t *testing.T) {
	gin.SetMode(gin.TestMode)
	repository := &fakeRepository{}
	router := gin.New()
	group := router.Group("/design-projects", func(ctx *gin.Context) { ctx.Set("userID", "user-1"); ctx.Next() })
	RegisterProjectRoutes(group, repository)
	response := httptest.NewRecorder()
	request := httptest.NewRequest(http.MethodPut, "/design-projects/project-1/pathways", strings.NewReader(`{"pathwayId":"11111111-1111-1111-1111-111111111111","role":"primary"}`))
	request.Header.Set("Content-Type", "application/json")
	router.ServeHTTP(response, request)
	if response.Code != http.StatusOK || repository.ownerID != "user-1" || repository.input.Role != "primary" {
		t.Fatalf("status=%d owner=%s input=%+v", response.Code, repository.ownerID, repository.input)
	}
}

func TestLinkPathwayRejectsUnknownRole(t *testing.T) {
	gin.SetMode(gin.TestMode)
	router := gin.New()
	RegisterProjectRoutes(router.Group("/design-projects"), &fakeRepository{})
	response := httptest.NewRecorder()
	request := httptest.NewRequest(http.MethodPut, "/design-projects/project-1/pathways", strings.NewReader(`{"pathwayId":"11111111-1111-1111-1111-111111111111","role":"execute"}`))
	request.Header.Set("Content-Type", "application/json")
	router.ServeHTTP(response, request)
	if response.Code != http.StatusBadRequest {
		t.Fatalf("status=%d body=%s", response.Code, response.Body.String())
	}
}
