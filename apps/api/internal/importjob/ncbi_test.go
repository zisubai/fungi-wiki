package importjob

import (
	"context"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"
)

func TestNCBIClientFetchFungi(t *testing.T) {
	server := httptest.NewServer(http.HandlerFunc(func(writer http.ResponseWriter, request *http.Request) {
		switch request.URL.Path {
		case "/esearch.fcgi":
			writer.Header().Set("Content-Type", "application/json")
			_, _ = writer.Write([]byte(`{"esearchresult":{"idlist":["123"]}}`))
		case "/efetch.fcgi":
			writer.Header().Set("Content-Type", "application/xml")
			_, _ = writer.Write([]byte(`<TaxaSet><Taxon><TaxId>123</TaxId><ScientificName>Example fungorum</ScientificName><Rank>species</Rank><OtherNames><Synonym>Old example</Synonym></OtherNames><LineageEx><Taxon><ScientificName>Fungi</ScientificName><Rank>kingdom</Rank></Taxon><Taxon><ScientificName>Ascomycota</ScientificName><Rank>phylum</Rank></Taxon><Taxon><ScientificName>Exampleales</ScientificName><Rank>order</Rank></Taxon><Taxon><ScientificName>Example</ScientificName><Rank>genus</Rank></Taxon></LineageEx></Taxon></TaxaSet>`))
		default:
			http.NotFound(writer, request)
		}
	}))
	defer server.Close()

	client := &NCBIClient{baseURL: server.URL, httpClient: &http.Client{Timeout: time.Second}}
	rows, err := client.FetchFungi(context.Background(), 1)
	if err != nil {
		t.Fatal(err)
	}
	if len(rows) != 1 {
		t.Fatalf("expected one row, got %d", len(rows))
	}
	row := rows[0]
	if row.ExternalID != "123" || row.ExternalSource != "NCBI Taxonomy" || row.Phylum != "Ascomycota" || row.Slug != "example-fungorum" {
		t.Fatalf("unexpected row: %+v", row)
	}
	if !strings.Contains(row.LocalizedSummary, "Ascomycota") || len(row.Aliases) != 1 {
		t.Fatalf("source metadata missing: %+v", row)
	}
}

func TestFormalSpeciesFilter(t *testing.T) {
	for _, value := range []string{"uncultured fungus", "Candida sp. X", "Fungi"} {
		if isFormalSpeciesName(value) {
			t.Fatalf("expected %q to be filtered", value)
		}
	}
	if !isFormalSpeciesName("Saccharomyces cerevisiae") {
		t.Fatal("formal binomial should be accepted")
	}
}
