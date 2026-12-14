package migrations

import (
	"fmt"
	"slices"
	"strings"
)

// The original scripts and their recorded checksums must remain immutable.
// Run the schema prerequisite once, before the first import that needs it.
func executionOrder(names []string) []string {
	const prerequisite = "084_legacy_import_schema.sql"
	i := slices.Index(names, prerequisite)
	j := slices.IndexFunc(names, func(name string) bool { return strings.HasPrefix(name, "030_") })
	if j >= 0 && i > j {
		copy(names[j+1:i+1], names[j:i])
		names[j] = prerequisite
	}
	return names
}

// Only pending legacy imports need these corrections. Never change the bytes
// used for checksum validation, or allow a script to commit before its ledger row.
func migrationSQL(name, sql string) (string, error) {
	number, _, _ := strings.Cut(name, "_")
	if number < "030" || number > "080" {
		return sql, nil
	}
	header, body, ok := strings.Cut(sql, "BEGIN;")
	body, end := strings.CutSuffix(strings.TrimSpace(body), "COMMIT;")
	if !ok || !end {
		return "", fmt.Errorf("unexpected transaction wrapper in %s", name)
	}
	sql = header + body
	switch number {
	case "036":
		// No URL was supplied. Leave the optional field null.
		sql = strings.Replace(sql, "doi, source_url, abstract", "doi, abstract", 1)
	case "041", "064", "065", "066":
		field := "ecology"
		if number == "066" {
			field = "research_value"
		}
		// Use the column default for missing data and preserve existing values.
		sql = strings.Replace(sql, ", "+field+",", ",", 1)
		sql = strings.Replace(sql, field+" = EXCLUDED."+field+",", "", 1)
	case "078":
		// The same alias occurs twice in one VALUES list. NOT EXISTS alone
		// only sees rows from earlier statements.
		sql = strings.ReplaceAll(sql, "lower(v.alias_name));",
			"lower(v.alias_name)) ON CONFLICT (species_id, lower(alias_name)) DO NOTHING;")
	}
	return sql, nil
}
