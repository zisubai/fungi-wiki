package migrations

import (
	"strings"
	"testing"
)

func TestNamesAreOrdered(t *testing.T) {
	names, err := Names()
	if err != nil {
		t.Fatal(err)
	}
	if len(names) < 4 {
		t.Fatalf("expected at least four migrations, got %v", names)
	}
	for index := 1; index < len(names); index++ {
		if names[index-1] >= names[index] {
			t.Fatalf("migrations are not ordered: %v", names)
		}
	}
}

func TestChecksumIsStable(t *testing.T) {
	first := checksumOf([]byte("SELECT 1;"))
	second := checksumOf([]byte("SELECT 1;"))
	if first != second || len(first) != 64 {
		t.Fatalf("unexpected checksum %q", first)
	}
}

func TestSecurityEventsRemainAppendOnly(t *testing.T) {
	content, err := files.ReadFile("021_protect_security_events.sql")
	if err != nil {
		t.Fatal(err)
	}
	migration := string(content)
	for _, required := range []string{
		"BEFORE UPDATE OR DELETE ON security_events",
		"RAISE EXCEPTION 'security events are append-only",
		"CREATE OR REPLACE FUNCTION cleanup_expired_security_events",
		"SECURITY DEFINER",
		"REVOKE ALL ON FUNCTION cleanup_expired_security_events",
	} {
		if !strings.Contains(migration, required) {
			t.Fatalf("security event protection is missing %q", required)
		}
	}
}

func TestSecurityEventsUseHashChain(t *testing.T) {
	content, err := files.ReadFile("022_security_event_hash_chain.sql")
	if err != nil {
		t.Fatal(err)
	}
	migration := string(content)
	for _, required := range []string{
		"calculate_security_event_hash",
		"pg_advisory_xact_lock",
		"BEFORE INSERT ON security_events",
		"chain_sequence",
		"previous_hash",
		"event_hash",
	} {
		if !strings.Contains(migration, required) {
			t.Fatalf("security event hash chain is missing %q", required)
		}
	}
}

func TestFeaturedSpeciesPaperEvidenceIsTraceableAndIdempotent(t *testing.T) {
	content, err := files.ReadFile("029_featured_species_paper_evidence.sql")
	if err != nil {
		t.Fatal(err)
	}
	migration := string(content)
	for _, required := range []string{
		"CREATE TEMP TABLE seed_paper_evidence_029",
		"publication_year INTEGER",
		"doi TEXT",
		"pmid TEXT",
		"editorial_summary TEXT",
		"short_quote TEXT",
		"WHERE lower(l.doi)=lower(p.doi)",
		"WHERE NOT EXISTS",
	} {
		if !strings.Contains(migration, required) {
			t.Fatalf("paper evidence migration is missing %q", required)
		}
	}

	if count := strings.Count(migration, "\n('"); count != 20 {
		t.Fatalf("expected 20 featured species paper records, got %d", count)
	}
}
