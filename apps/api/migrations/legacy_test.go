package migrations

import (
	"slices"
	"strings"
	"testing"
)

func TestLegacyImportOrder(t *testing.T) {
	names, err := Names()
	if err != nil {
		t.Fatal(err)
	}
	order := executionOrder(slices.Clone(names))
	i := slices.Index(order, "084_legacy_import_schema.sql")
	if i <= 0 || i+1 >= len(order) || !strings.HasPrefix(order[i-1], "029_") || !strings.HasPrefix(order[i+1], "030_") {
		t.Fatal("missing schema prerequisite before import 030")
	}
	slices.Sort(order)
	if !slices.Equal(order, names) {
		t.Fatal("execution order dropped or duplicated a migration")
	}
}

func TestLegacyImportTransactions(t *testing.T) {
	names, err := Names()
	if err != nil {
		t.Fatal(err)
	}
	for _, name := range names {
		raw, err := files.ReadFile(name)
		if err != nil {
			t.Fatal(err)
		}
		sql, err := migrationSQL(name, string(raw))
		if err != nil {
			t.Fatal(err)
		}
		if name < "030_" || name >= "081_" {
			if sql != string(raw) {
				t.Errorf("unexpected change to %s", name)
			}
			continue
		}
		if strings.Contains(sql, "BEGIN;") || strings.Contains(sql, "COMMIT;") {
			t.Errorf("%s could commit outside the runner transaction", name)
		}
	}
}
