package pathway

import (
	"context"
	"errors"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
)

var ErrNotFound = errors.New("pathway not found")
var ErrDuplicateCode = errors.New("pathway code already exists")
var ErrProjectNotFound = errors.New("design project not found")
var ErrLinked = errors.New("pathway is linked to a design project")

type Repository interface {
	List(context.Context, string, bool) ([]Pathway, error)
	Get(context.Context, string, bool) (Pathway, error)
	Create(context.Context, Input) (Pathway, error)
	Update(context.Context, string, Input) (Pathway, error)
	Delete(context.Context, string) error
	ListProject(context.Context, string, string) ([]ProjectLink, error)
	LinkProject(context.Context, string, string, LinkInput) (ProjectLink, error)
	UnlinkProject(context.Context, string, string, string) error
}

type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(pool *pgxpool.Pool) *PostgresRepository {
	return &PostgresRepository{pool: pool}
}

const fields = `p.id::text,p.code,p.name,COALESCE(p.category,''),COALESCE(p.description,''),p.input_compounds,p.output_compounds,COALESCE(p.external_database,''),COALESCE(p.external_id,''),COALESCE(p.source_url,''),COALESCE(p.evidence_summary,''),p.status,p.created_at,p.updated_at`

func scan(row interface{ Scan(...any) error }) (Pathway, error) {
	var item Pathway
	err := row.Scan(&item.ID, &item.Code, &item.Name, &item.Category, &item.Description, &item.InputCompounds, &item.OutputCompounds, &item.ExternalDatabase, &item.ExternalID, &item.SourceURL, &item.EvidenceSummary, &item.Status, &item.CreatedAt, &item.UpdatedAt)
	return item, err
}

func (repository *PostgresRepository) List(ctx context.Context, query string, publishedOnly bool) ([]Pathway, error) {
	pattern := "%" + strings.TrimSpace(query) + "%"
	rows, err := repository.pool.Query(ctx, `SELECT `+fields+` FROM pathways p WHERE ($1='' OR p.name ILIKE $2 OR p.code ILIKE $2 OR p.category ILIKE $2 OR EXISTS(SELECT 1 FROM unnest(p.input_compounds||p.output_compounds) compound WHERE compound ILIKE $2)) AND (NOT $3 OR p.status='published') ORDER BY p.category,p.name`, strings.TrimSpace(query), pattern, publishedOnly)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	items := []Pathway{}
	for rows.Next() {
		item, scanErr := scan(rows)
		if scanErr != nil {
			return nil, scanErr
		}
		items = append(items, item)
	}
	return items, rows.Err()
}

func (repository *PostgresRepository) Get(ctx context.Context, idOrCode string, publishedOnly bool) (Pathway, error) {
	item, err := scan(repository.pool.QueryRow(ctx, `SELECT `+fields+` FROM pathways p WHERE (p.id::text=$1 OR p.code=$1) AND (NOT $2 OR p.status='published')`, idOrCode, publishedOnly))
	if errors.Is(err, pgx.ErrNoRows) {
		return Pathway{}, ErrNotFound
	}
	return item, err
}

func (repository *PostgresRepository) Create(ctx context.Context, input Input) (Pathway, error) {
	status := "draft"
	if input.Status == "archived" {
		status = "archived"
	}
	item, err := scan(repository.pool.QueryRow(ctx, `INSERT INTO pathways(code,name,category,description,input_compounds,output_compounds,external_database,external_id,source_url,evidence_summary,status) VALUES($1,$2,NULLIF($3,''),NULLIF($4,''),$5,$6,NULLIF($7,''),NULLIF($8,''),NULLIF($9,''),NULLIF($10,''),$11) RETURNING `+strings.ReplaceAll(fields, "p.", ""), input.Code, input.Name, input.Category, input.Description, input.InputCompounds, input.OutputCompounds, input.ExternalDatabase, input.ExternalID, input.SourceURL, input.EvidenceSummary, status))
	if uniqueViolation(err) {
		return Pathway{}, ErrDuplicateCode
	}
	return item, err
}

func (repository *PostgresRepository) Update(ctx context.Context, idOrCode string, input Input) (Pathway, error) {
	status := "draft"
	if input.Status == "archived" {
		status = "archived"
	}
	item, err := scan(repository.pool.QueryRow(ctx, `UPDATE pathways SET code=$2,name=$3,category=NULLIF($4,''),description=NULLIF($5,''),input_compounds=$6,output_compounds=$7,external_database=NULLIF($8,''),external_id=NULLIF($9,''),source_url=NULLIF($10,''),evidence_summary=NULLIF($11,''),status=$12,updated_at=NOW() WHERE (id::text=$1 OR code=$1) AND status<>'pending_review' RETURNING `+strings.ReplaceAll(fields, "p.", ""), idOrCode, input.Code, input.Name, input.Category, input.Description, input.InputCompounds, input.OutputCompounds, input.ExternalDatabase, input.ExternalID, input.SourceURL, input.EvidenceSummary, status))
	if errors.Is(err, pgx.ErrNoRows) {
		return Pathway{}, ErrNotFound
	}
	if uniqueViolation(err) {
		return Pathway{}, ErrDuplicateCode
	}
	return item, err
}

func (repository *PostgresRepository) Delete(ctx context.Context, idOrCode string) error {
	result, err := repository.pool.Exec(ctx, `DELETE FROM pathways WHERE id::text=$1 OR code=$1`, idOrCode)
	if foreignKeyViolation(err) {
		return ErrLinked
	}
	if err != nil {
		return err
	}
	if result.RowsAffected() == 0 {
		return ErrNotFound
	}
	return nil
}

func (repository *PostgresRepository) ListProject(ctx context.Context, ownerID, projectID string) ([]ProjectLink, error) {
	rows, err := repository.pool.Query(ctx, `SELECT `+fields+`,dpp.pathway_role,COALESCE(dpp.notes,'') FROM design_project_pathways dpp JOIN design_projects dp ON dp.id=dpp.project_id JOIN pathways p ON p.id=dpp.pathway_id AND p.status='published' WHERE dp.id::text=$1 AND dp.owner_id=$2::uuid ORDER BY dpp.created_at`, projectID, ownerID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	items := []ProjectLink{}
	for rows.Next() {
		var item ProjectLink
		err = rows.Scan(&item.ID, &item.Code, &item.Name, &item.Category, &item.Description, &item.InputCompounds, &item.OutputCompounds, &item.ExternalDatabase, &item.ExternalID, &item.SourceURL, &item.EvidenceSummary, &item.Status, &item.CreatedAt, &item.UpdatedAt, &item.Role, &item.Notes)
		if err != nil {
			return nil, err
		}
		items = append(items, item)
	}
	return items, rows.Err()
}

func (repository *PostgresRepository) LinkProject(ctx context.Context, ownerID, projectID string, input LinkInput) (ProjectLink, error) {
	result, err := repository.pool.Exec(ctx, `INSERT INTO design_project_pathways(project_id,pathway_id,pathway_role,notes) SELECT dp.id,p.id,$4,NULLIF($5,'') FROM design_projects dp JOIN pathways p ON p.id::text=$3 AND p.status='published' WHERE dp.id::text=$1 AND dp.owner_id=$2::uuid AND dp.status='draft' ON CONFLICT(project_id,pathway_id) DO UPDATE SET pathway_role=EXCLUDED.pathway_role,notes=EXCLUDED.notes`, projectID, ownerID, input.PathwayID, input.Role, input.Notes)
	if err != nil {
		return ProjectLink{}, err
	}
	if result.RowsAffected() == 0 {
		return ProjectLink{}, ErrProjectNotFound
	}
	items, err := repository.ListProject(ctx, ownerID, projectID)
	if err != nil {
		return ProjectLink{}, err
	}
	for _, item := range items {
		if item.ID == input.PathwayID {
			return item, nil
		}
	}
	return ProjectLink{}, ErrNotFound
}

func (repository *PostgresRepository) UnlinkProject(ctx context.Context, ownerID, projectID, pathwayID string) error {
	result, err := repository.pool.Exec(ctx, `DELETE FROM design_project_pathways dpp USING design_projects dp WHERE dpp.project_id=dp.id AND dp.id::text=$1 AND dp.owner_id=$2::uuid AND dp.status='draft' AND dpp.pathway_id::text=$3`, projectID, ownerID, pathwayID)
	if err != nil {
		return err
	}
	if result.RowsAffected() == 0 {
		return ErrNotFound
	}
	return nil
}

func uniqueViolation(err error) bool {
	var target *pgconn.PgError
	return errors.As(err, &target) && target.Code == "23505"
}
func foreignKeyViolation(err error) bool {
	var target *pgconn.PgError
	return errors.As(err, &target) && target.Code == "23503"
}
