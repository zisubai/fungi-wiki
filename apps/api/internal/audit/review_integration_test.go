package audit

import (
	"context"
	"os"
	"testing"

	"github.com/jackc/pgx/v5"
)

func TestReviewUpdatesPublicationTime(t *testing.T) {
	url := os.Getenv("TEST_DATABASE_URL")
	if url == "" {
		t.Skip("set TEST_DATABASE_URL to run PostgreSQL integration tests")
	}
	ctx := t.Context()
	conn, err := pgx.Connect(ctx, url)
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close(context.Background())
	tx, err := conn.Begin(ctx)
	if err != nil {
		t.Fatal(err)
	}
	defer tx.Rollback(context.Background())
	var id string
	if _, err = tx.Exec(ctx, `CREATE TEMP TABLE species (id uuid, status varchar(40), published_at timestamptz) ON COMMIT DROP`); err != nil {
		t.Fatal(err)
	}
	if err = tx.QueryRow(ctx, `INSERT INTO pg_temp.species (id,status) VALUES (gen_random_uuid(),'pending_review') RETURNING id::text`).Scan(&id); err != nil {
		t.Fatal(err)
	}
	for _, status := range []string{"published", "draft"} {
		var got string
		var dated bool
		err = tx.QueryRow(ctx, updateSpeciesReviewSQL+" RETURNING status,published_at IS NOT NULL", id, status).Scan(&got, &dated)
		if err != nil {
			t.Fatal(err)
		}
		if got != status || dated != (status == "published") {
			t.Fatalf("want %s, got %s with timestamp=%v", status, got, dated)
		}
	}
}
