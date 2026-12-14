package site

import (
	"bytes"
	"encoding/json"
	"net/http/httptest"
	"testing"

	"fungi-wiki/apps/api/internal/auth"
	"github.com/gin-gonic/gin"
)

func fixture() Content {
	return Content{Brand: "Fungi Wiki", Title: "微生物", Description: "百科", Button: "搜索", Color: "#087653", Nav: []string{"search", "recommend", "pathways", "designs", "topics"}, Links: []string{"topics", "recommend", "pathways", "designs"}, Featured: []string{}}
}

func TestSiteValidation(t *testing.T) {
	if !fixture().valid() {
		t.Fatal("invalid fixture")
	}
	for _, change := range []func(*Content){
		func(s *Content) { s.Nav[0] = "topics" },
		func(s *Content) { s.Logo = "data:image/svg+xml;base64,PHN2Zz4=" },
		func(s *Content) { s.Art = "data:image/png;base64,YWJj" },
		func(s *Content) { s.Featured = []string{"../admin"} },
		func(s *Content) { s.Color = "url(test)" },
		func(s *Content) { s.Title = " " },
	} {
		s := fixture()
		change(&s)
		if s.valid() {
			t.Fatal("accepted invalid site settings")
		}
	}
}

func TestSitePublicationPermissions(t *testing.T) {
	router := gin.New()
	tokens := auth.NewTokenService("test-only")
	api := router.Group("/api")
	Register(api, api.Group("/admin", auth.Authenticate(tokens), auth.AuthorizeAdmin()), nil)
	for _, tc := range []struct {
		role, method string
		want         int
	}{
		{"", "GET", 401}, {"member", "GET", 403}, {"expert", "GET", 403}, {"operator", "POST", 403},
	} {
		data, _ := json.Marshal(gin.H{"content": fixture(), "publish": true})
		req := httptest.NewRequest(tc.method, "/api/admin/site", bytes.NewReader(data))
		if tc.role != "" {
			token, _, err := tokens.Issue(auth.User{ID: "1", Role: tc.role})
			if err != nil {
				t.Fatal(err)
			}
			req.Header.Set("Authorization", "Bearer "+token)
		}
		w := httptest.NewRecorder()
		router.ServeHTTP(w, req)
		if w.Code != tc.want {
			t.Fatalf("%v got %d", tc, w.Code)
		}
	}
}
