package evidence

import "testing"

func TestNormalizeCitation(t *testing.T) {
	for _, raw := range []string{"10.1234/ABC", " DOI: 10.1234/ABC ", "https://doi.org/10.1234/ABC?ref=test", "http://dx.doi.org/10.1234/abc"} {
		x := CreateInput{Title: " Title ", Conclusion: " Note ", DOI: raw}
		if err := normalize(&x); err != nil || x.DOI != "10.1234/abc" || x.Title != "Title" {
			t.Errorf("%s: %v %v", raw, x, err)
		}
	}
	x := CreateInput{Title: "Title", Conclusion: "Note", SourceURL: "https://doi.org/10.1234/ABC"}
	if err := normalize(&x); err != nil || x.DOI != "10.1234/abc" {
		t.Fatal(x, err)
	}
	for _, bad := range []string{"10.1234/other", "garbage", "10.12/a", "10.1234/a b"} {
		x.DOI = bad
		if normalize(&x) == nil {
			t.Errorf("accepted %q", bad)
		}
	}
}
