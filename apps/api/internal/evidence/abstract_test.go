package evidence

import (
	"encoding/json"
	"github.com/gin-gonic/gin"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
)

func TestAbstractPreview(t *testing.T) {
	upstream := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		var input struct {
			Model    string
			Messages []struct{ Role, Content string }
		}
		if err := json.NewDecoder(r.Body).Decode(&input); err != nil || len(input.Messages) != 2 || input.Model != "fixture" || r.Header.Get("Authorization") != "Bearer test-key" {
			t.Error("malformed model request")
			w.WriteHeader(400)
			return
		}
		if input.Messages[0].Role != "system" || input.Messages[1].Role != "user" {
			t.Error("missing role separation")
		}
		switch input.Messages[1].Content {
		case "limit":
			w.WriteHeader(429)
		case "broken":
			w.Write([]byte("private diagnostic"))
		case "cut":
			w.Write([]byte(`{"choices":[{"message":{"content":"未完成"},"finish_reason":"length"}]}`))
		case "translation", "summary":
			if (input.Messages[1].Content == "translation") != strings.Contains(input.Messages[0].Content, "忠实翻译") {
				t.Error("wrong task")
			}
			w.Write([]byte(`{"choices":[{"message":{"content":"中文草稿"},"finish_reason":"stop"}]}`))
		default:
			t.Error("unexpected request")
		}
	}))
	defer upstream.Close()
	// Test the production handler with the fixture's trusted TLS transport.
	router := gin.New()
	router.POST("/test", abstractHandler(upstream.Client(), upstream.URL, "test-key", "fixture"))
	RegisterAbstract(router.Group("/admin"), "", "", "")
	for _, tc := range []struct {
		mode, text string
		code       int
	}{
		{"translate", "translation", 200}, {"summarize", "summary", 200}, {"bad", "no", 400}, {"translate", "  ", 400}, {"translate", strings.Repeat("文", 6001), 400}, {"translate", "limit", 429}, {"translate", "broken", 502}, {"translate", "cut", 502},
	} {
		body, _ := json.Marshal(gin.H{"mode": tc.mode, "text": tc.text})
		w := httptest.NewRecorder()
		router.ServeHTTP(w, httptest.NewRequest("POST", "/test", strings.NewReader(string(body))))
		if w.Code != tc.code || strings.Contains(w.Body.String(), "private") || tc.code == 200 && !strings.Contains(w.Body.String(), "中文草稿") {
			t.Fatal(w.Code, w.Body.String())
		}
	}
	w := httptest.NewRecorder()
	router.ServeHTTP(w, httptest.NewRequest("POST", "/admin/literature/abstract", nil))
	if w.Code != 503 {
		t.Fatal(w.Code)
	}
}
