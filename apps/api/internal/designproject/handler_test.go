package designproject

import (
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/gin-gonic/gin"
)

type fakeRepository struct {
	ownerID string
	input   Input
}

func (repository *fakeRepository) List(_ context.Context, ownerID string) ([]Project, error) {
	repository.ownerID = ownerID
	return []Project{{ID: "project-1", Name: "乳酸设计", Status: "draft"}}, nil
}
func (repository *fakeRepository) Create(_ context.Context, ownerID string, input Input) (Project, error) {
	repository.ownerID, repository.input = ownerID, input
	return Project{ID: "project-1", Name: input.Name, TargetType: input.TargetType, TargetValue: input.TargetValue, Status: "draft"}, nil
}
func (repository *fakeRepository) Update(context.Context, string, string, Input) (Project, error) {
	return Project{}, nil
}
func (repository *fakeRepository) Delete(context.Context, string, string) error { return nil }

func testRouter(repository Repository) *gin.Engine {
	gin.SetMode(gin.TestMode)
	router := gin.New()
	group := router.Group("/design-projects", func(ctx *gin.Context) { ctx.Set("userID", "user-1"); ctx.Next() })
	RegisterUserRoutes(group, repository)
	return router
}

func TestListDesignProjectsUsesAuthenticatedOwner(t *testing.T) {
	repository := &fakeRepository{}
	response := httptest.NewRecorder()
	testRouter(repository).ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/design-projects", nil))
	if response.Code != http.StatusOK || repository.ownerID != "user-1" || !strings.Contains(response.Body.String(), "乳酸设计") {
		t.Fatalf("unexpected response: status=%d owner=%s body=%s", response.Code, repository.ownerID, response.Body.String())
	}
}

func TestCreateDesignProjectValidatesAndPersistsInput(t *testing.T) {
	repository := &fakeRepository{}
	response := httptest.NewRecorder()
	request := httptest.NewRequest(http.MethodPost, "/design-projects", strings.NewReader(`{"name":"乳酸设计","targetType":"product","targetValue":"L-lactic acid"}`))
	request.Header.Set("Content-Type", "application/json")
	testRouter(repository).ServeHTTP(response, request)
	if response.Code != http.StatusCreated || repository.ownerID != "user-1" || repository.input.TargetValue != "L-lactic acid" {
		t.Fatalf("unexpected create: status=%d owner=%s input=%+v", response.Code, repository.ownerID, repository.input)
	}
}

func TestCreateDesignProjectRejectsUnknownTargetType(t *testing.T) {
	response := httptest.NewRecorder()
	request := httptest.NewRequest(http.MethodPost, "/design-projects", strings.NewReader(`{"name":"测试","targetType":"unknown","targetValue":"x"}`))
	request.Header.Set("Content-Type", "application/json")
	testRouter(&fakeRepository{}).ServeHTTP(response, request)
	if response.Code != http.StatusBadRequest {
		t.Fatalf("status = %d body=%s", response.Code, response.Body.String())
	}
}

func TestReadingProjectUsesNameWithoutDesignFields(t *testing.T) {
	repo := &fakeRepository{}
	for _, test := range []struct {
		body string
		want int
	}{
		{`{"name":" 读书笔记 ","targetType":"reading"}`, 201},
		{`{"name":"目标","targetType":"function"}`, 400},
		{`{"name":" ","targetType":"reading"}`, 400},
	} {
		res := httptest.NewRecorder()
		req := httptest.NewRequest(http.MethodPost, "/design-projects", strings.NewReader(test.body))
		req.Header.Set("Content-Type", "application/json")
		testRouter(repo).ServeHTTP(res, req)
		if res.Code != test.want {
			t.Fatalf("expected %d, got %d: %s", test.want, res.Code, res.Body.String())
		}
	}
	if repo.input.TargetValue != "读书笔记" {
		t.Fatal("missing reading project title")
	}
}
