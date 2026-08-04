package httpserver

import (
	"net/http"
	"net/http/httptest"
	"testing"

	"fungi-wiki/apps/api/internal/config"
)

func TestSplitCommaSeparated(t *testing.T) {
	items := splitCommaSeparated("127.0.0.1, ::1, 10.0.0.0/8, ")
	want := []string{"127.0.0.1", "::1", "10.0.0.0/8"}
	if len(items) != len(want) {
		t.Fatalf("items = %#v", items)
	}
	for index := range want {
		if items[index] != want[index] {
			t.Fatalf("items[%d] = %q, want %q", index, items[index], want[index])
		}
	}
}

func TestMetricsEndpointRequiresExplicitEnablement(t *testing.T) {
	for _, test := range []struct {
		name    string
		enabled bool
		status  int
	}{
		{name: "disabled", enabled: false, status: http.StatusNotFound},
		{name: "enabled", enabled: true, status: http.StatusOK},
	} {
		t.Run(test.name, func(t *testing.T) {
			router, err := NewRouter(config.Config{TrustedProxies: "127.0.0.1", MetricsEnabled: test.enabled}, nil)
			if err != nil {
				t.Fatalf("create router: %v", err)
			}
			response := httptest.NewRecorder()
			router.ServeHTTP(response, httptest.NewRequest(http.MethodGet, "/metrics", nil))
			if response.Code != test.status {
				t.Fatalf("status = %d, want %d", response.Code, test.status)
			}
		})
	}
}

func TestNewRouterRejectsInvalidTrustedProxy(t *testing.T) {
	_, err := NewRouter(config.Config{TrustedProxies: "not-an-ip"}, nil)
	if err == nil {
		t.Fatal("expected invalid trusted proxy error")
	}
}
