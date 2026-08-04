package importjob

import (
	"context"
	"encoding/json"
	"encoding/xml"
	"fmt"
	"net/http"
	"net/url"
	"regexp"
	"strings"
	"time"
)

const ncbiEUtilsBaseURL = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils"

type NCBICollector interface {
	FetchFungi(context.Context, int) ([]SpeciesRow, error)
}

type NCBIClient struct {
	baseURL    string
	httpClient *http.Client
}

func NewNCBIClient() *NCBIClient {
	return &NCBIClient{baseURL: ncbiEUtilsBaseURL, httpClient: &http.Client{Timeout: 60 * time.Second}}
}

type esearchResponse struct {
	Result struct {
		IDs []string `json:"idlist"`
	} `json:"esearchresult"`
}

type ncbiTaxaSet struct {
	Taxa []ncbiTaxon `xml:"Taxon"`
}

type ncbiTaxon struct {
	TaxID          string `xml:"TaxId"`
	ScientificName string `xml:"ScientificName"`
	Rank           string `xml:"Rank"`
	OtherNames     struct {
		Synonyms        []string `xml:"Synonym"`
		GenbankSynonyms []string `xml:"GenbankSynonym"`
		CommonNames     []string `xml:"CommonName"`
	} `xml:"OtherNames"`
	Lineage []struct {
		ScientificName string `xml:"ScientificName"`
		Rank           string `xml:"Rank"`
	} `xml:"LineageEx>Taxon"`
}

func (client *NCBIClient) FetchFungi(ctx context.Context, limit int) ([]SpeciesRow, error) {
	if limit <= 0 || limit > 500 {
		limit = 500
	}
	candidateLimit := limit * 10
	searchURL := client.baseURL + "/esearch.fcgi?" + url.Values{
		"db":      {"taxonomy"},
		"term":    {"txid4751[Subtree] AND species[Rank]"},
		"retmax":  {fmt.Sprintf("%d", candidateLimit)},
		"retmode": {"json"},
		"tool":    {"fungi-wiki"},
	}.Encode()
	var search esearchResponse
	if err := client.get(ctx, searchURL, &search); err != nil {
		return nil, fmt.Errorf("search NCBI taxonomy: %w", err)
	}
	if len(search.Result.IDs) == 0 {
		return nil, fmt.Errorf("NCBI taxonomy returned no fungal species")
	}
	taxa := ncbiTaxaSet{Taxa: make([]ncbiTaxon, 0, len(search.Result.IDs))}
	for start := 0; start < len(search.Result.IDs); start += 100 {
		end := start + 100
		if end > len(search.Result.IDs) {
			end = len(search.Result.IDs)
		}
		batch, err := client.fetchTaxa(ctx, search.Result.IDs[start:end])
		if err != nil {
			return nil, err
		}
		taxa.Taxa = append(taxa.Taxa, batch.Taxa...)
		if end < len(search.Result.IDs) {
			select {
			case <-ctx.Done():
				return nil, ctx.Err()
			case <-time.After(350 * time.Millisecond):
			}
		}
	}
	retrievedAt := time.Now().UTC()
	rows := make([]SpeciesRow, 0, len(taxa.Taxa))
	for _, taxon := range taxa.Taxa {
		if strings.ToLower(taxon.Rank) != "species" || !isFormalSpeciesName(taxon.ScientificName) {
			continue
		}
		row := taxon.toSpeciesRow(len(rows)+1, retrievedAt)
		rows = append(rows, row)
		if len(rows) == limit {
			break
		}
	}
	return rows, nil
}

func (client *NCBIClient) fetchTaxa(ctx context.Context, ids []string) (ncbiTaxaSet, error) {
	fetchURL := client.baseURL + "/efetch.fcgi?" + url.Values{
		"db":      {"taxonomy"},
		"id":      {strings.Join(ids, ",")},
		"retmode": {"xml"},
		"tool":    {"fungi-wiki"},
	}.Encode()
	request, err := http.NewRequestWithContext(ctx, http.MethodGet, fetchURL, nil)
	if err != nil {
		return ncbiTaxaSet{}, err
	}
	request.Header.Set("User-Agent", "fungi-wiki/1.0")
	response, err := client.httpClient.Do(request)
	if err != nil {
		return ncbiTaxaSet{}, fmt.Errorf("fetch NCBI taxonomy: %w", err)
	}
	defer response.Body.Close()
	if response.StatusCode != http.StatusOK {
		return ncbiTaxaSet{}, fmt.Errorf("fetch NCBI taxonomy: HTTP %d", response.StatusCode)
	}
	var taxa ncbiTaxaSet
	if err = xml.NewDecoder(response.Body).Decode(&taxa); err != nil {
		return ncbiTaxaSet{}, fmt.Errorf("decode NCBI taxonomy: %w", err)
	}
	return taxa, nil
}

func (client *NCBIClient) get(ctx context.Context, endpoint string, target any) error {
	request, err := http.NewRequestWithContext(ctx, http.MethodGet, endpoint, nil)
	if err != nil {
		return err
	}
	request.Header.Set("User-Agent", "fungi-wiki/1.0")
	response, err := client.httpClient.Do(request)
	if err != nil {
		return err
	}
	defer response.Body.Close()
	if response.StatusCode != http.StatusOK {
		return fmt.Errorf("HTTP %d", response.StatusCode)
	}
	return json.NewDecoder(response.Body).Decode(target)
}

func (taxon ncbiTaxon) toSpeciesRow(rowNumber int, retrievedAt time.Time) SpeciesRow {
	lineage := map[string]string{}
	for _, node := range taxon.Lineage {
		lineage[strings.ToLower(node.Rank)] = node.ScientificName
	}
	aliases := uniqueStrings(append(append(taxon.OtherNames.Synonyms, taxon.OtherNames.GenbankSynonyms...), taxon.OtherNames.CommonNames...))
	summary := fmt.Sprintf("该物种在 NCBI Taxonomy 中归属于%s，当前接受的学名为 %s。此条目由系统采集，中文专业内容需经专家补充和审核。", lineageDescription(lineage), taxon.ScientificName)
	raw := map[string]any{"taxId": taxon.TaxID, "scientificName": taxon.ScientificName, "rank": taxon.Rank, "lineage": lineage, "aliases": aliases}
	return SpeciesRow{
		RowNumber:        rowNumber,
		Slug:             slugifyScientificName(taxon.ScientificName, taxon.TaxID),
		LatinName:        taxon.ScientificName,
		OrganismType:     "fungi",
		Summary:          summary,
		LocalizedSummary: summary,
		OriginalSummary:  fmt.Sprintf("NCBI Taxonomy record for %s (TaxID %s).", taxon.ScientificName, taxon.TaxID),
		Aliases:          aliases,
		Kingdom:          lineage["kingdom"],
		Phylum:           lineage["phylum"],
		ClassName:        lineage["class"],
		OrderName:        lineage["order"],
		Family:           lineage["family"],
		Genus:            lineage["genus"],
		ExternalSource:   "NCBI Taxonomy",
		ExternalID:       taxon.TaxID,
		SourceURL:        "https://www.ncbi.nlm.nih.gov/datasets/taxonomy/" + taxon.TaxID + "/",
		RetrievedAt:      &retrievedAt,
		RawPayload:       raw,
	}
}

func lineageDescription(lineage map[string]string) string {
	parts := make([]string, 0, 3)
	for _, rank := range []string{"phylum", "class", "order"} {
		if value := lineage[rank]; value != "" {
			parts = append(parts, value)
		}
	}
	if len(parts) == 0 {
		return "真菌界"
	}
	return strings.Join(parts, "、")
}

var slugCleaner = regexp.MustCompile(`[^a-z0-9]+`)

func slugifyScientificName(name, taxID string) string {
	slug := strings.Trim(slugCleaner.ReplaceAllString(strings.ToLower(name), "-"), "-")
	if slug == "" {
		return "ncbi-taxon-" + taxID
	}
	return slug
}

func isFormalSpeciesName(name string) bool {
	lower := strings.ToLower(strings.TrimSpace(name))
	if len(strings.Fields(lower)) < 2 {
		return false
	}
	for _, marker := range []string{" sp.", " cf.", " aff.", "uncultured", "unclassified", "environmental sample"} {
		if strings.Contains(lower, marker) {
			return false
		}
	}
	return true
}

func uniqueStrings(values []string) []string {
	seen := map[string]bool{}
	result := make([]string, 0, len(values))
	for _, value := range values {
		value = strings.TrimSpace(value)
		if value == "" || seen[strings.ToLower(value)] {
			continue
		}
		seen[strings.ToLower(value)] = true
		result = append(result, value)
	}
	return result
}
