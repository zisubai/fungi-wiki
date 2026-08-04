package speciesprofile

import (
	"context"
	"errors"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var ErrNotFound = errors.New("species profile not found")

type Repository interface {
	Get(context.Context, string) (Profile, error)
}
type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(pool *pgxpool.Pool) *PostgresRepository { return &PostgresRepository{pool} }
func (r *PostgresRepository) Get(ctx context.Context, id string) (Profile, error) {
	var p Profile
	err := r.pool.QueryRow(ctx, `SELECT sp.species_id::text,sp.taxonomy_summary,sp.morphology,sp.physiology,sp.ecology,sp.research_value,sp.safety_notes,COALESCE(sp.genome_url,''),sp.curated_level,sp.reviewed_at,sp.updated_at FROM species_profiles sp JOIN species s ON s.id=sp.species_id WHERE (s.id::text=$1 OR s.slug=$1) AND s.status='published'`, id).Scan(&p.SpeciesID, &p.TaxonomySummary, &p.Morphology, &p.Physiology, &p.Ecology, &p.ResearchValue, &p.SafetyNotes, &p.GenomeURL, &p.CuratedLevel, &p.ReviewedAt, &p.UpdatedAt)
	if errors.Is(err, pgx.ErrNoRows) {
		return Profile{}, ErrNotFound
	}
	return p, err
}
