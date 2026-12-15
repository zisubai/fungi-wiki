package audit

import (
	"context"
	"errors"
	"fmt"
	"strings"

	"fungi-wiki/apps/api/internal/evidence"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var ErrNotFound = errors.New("audit record not found")
var ErrInvalidState = errors.New("invalid audit state")
var ErrSpeciesNotFound = errors.New("species not found")
var ErrPathwayNotFound = errors.New("pathway not found")

type QualityGateError struct {
	Score   float64
	Missing []string
}

func (err *QualityGateError) Error() string {
	return fmt.Sprintf("发布质量门禁未通过（当前 %.0f 分）：%s", err.Score, strings.Join(err.Missing, "、"))
}

type Repository interface {
	List(context.Context, string) ([]Record, error)
	Submit(context.Context, string, string) (Record, error)
	SubmitPathway(context.Context, string, string) (Record, error)
	Review(context.Context, string, string, bool, string) (Record, error)
}
type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(p *pgxpool.Pool) *PostgresRepository { return &PostgresRepository{p} }

const selectSQL = `SELECT a.id::text,a.entity_type,a.entity_id::text,COALESCE(s.latin_name,p.name,''),a.action,a.status,COALESCE(a.comment,''),CASE WHEN a.entity_type='evidence' THEN a.evidence_submission WHEN a.entity_type='pathway' THEN jsonb_build_object('category',COALESCE(p.category,''),'description',COALESCE(p.description,''),'inputs',p.input_compounds,'outputs',p.output_compounds,'evidenceSummary',COALESCE(p.evidence_summary,''),'source',COALESCE(p.source_url,p.external_database||':'||p.external_id,'')) ELSE jsonb_build_object('safetyLevel',COALESCE(s.safety_level,''),'summary',COALESCE(s.summary,''),'qualityScore',COALESCE(s.data_quality_score,0)) END,a.submitted_at,a.reviewed_at FROM audit_records a LEFT JOIN species s ON (a.entity_type='species' AND s.id=a.entity_id) OR (a.entity_type='evidence' AND s.id=(a.evidence_submission->>'speciesId')::uuid) LEFT JOIN pathways p ON a.entity_type='pathway' AND p.id=a.entity_id`

func scan(row interface{ Scan(...any) error }) (Record, error) {
	var x Record
	e := row.Scan(&x.ID, &x.EntityType, &x.EntityID, &x.EntityName, &x.Action, &x.Status, &x.Comment, &x.Details, &x.SubmittedAt, &x.ReviewedAt)
	return x, e
}

type submissionQuality struct {
	score                                        float64
	safety, summary, function, culture, evidence bool
}

func (quality submissionQuality) validate() error {
	missing := make([]string, 0, 6)
	if quality.score < 60 {
		missing = append(missing, "数据质量至少 60 分")
	}
	checks := []struct {
		complete bool
		label    string
	}{{quality.safety, "安全等级"}, {quality.summary, "菌种摘要"}, {quality.function, "功能标签"}, {quality.culture, "培养条件"}, {quality.evidence, "文献证据"}}
	for _, check := range checks {
		if !check.complete {
			missing = append(missing, check.label)
		}
	}
	if len(missing) > 0 {
		return &QualityGateError{Score: quality.score, Missing: missing}
	}
	return nil
}

func loadSubmissionQuality(ctx context.Context, queryer interface {
	QueryRow(context.Context, string, ...any) pgx.Row
}, speciesID string) (submissionQuality, error) {
	var quality submissionQuality
	err := queryer.QueryRow(ctx, `
		SELECT data_quality_score,
		       NULLIF(BTRIM(safety_level), '') IS NOT NULL,
		       NULLIF(BTRIM(summary), '') IS NOT NULL,
		       EXISTS(SELECT 1 FROM species_functions sf WHERE sf.species_id=species.id),
		       EXISTS(SELECT 1 FROM culture_conditions cc WHERE cc.species_id=species.id),
		       EXISTS(SELECT 1 FROM evidences e WHERE e.species_id=species.id)
		FROM species WHERE id=$1::uuid FOR UPDATE
	`, speciesID).Scan(&quality.score, &quality.safety, &quality.summary, &quality.function, &quality.culture, &quality.evidence)
	return quality, err
}
func (r *PostgresRepository) List(ctx context.Context, status string) ([]Record, error) {
	args := []any{}
	q := selectSQL
	if status != "" {
		q += ` WHERE a.status=$1`
		args = append(args, status)
	}
	q += ` ORDER BY a.submitted_at DESC`
	rows, e := r.pool.Query(ctx, q, args...)
	if e != nil {
		return nil, e
	}
	defer rows.Close()
	xs := []Record{}
	for rows.Next() {
		x, e := scan(rows)
		if e != nil {
			return nil, e
		}
		xs = append(xs, x)
	}
	return xs, rows.Err()
}
func (r *PostgresRepository) Submit(ctx context.Context, v, submitterID string) (Record, error) {
	tx, e := r.pool.Begin(ctx)
	if e != nil {
		return Record{}, e
	}
	defer tx.Rollback(ctx)
	var sid string
	e = tx.QueryRow(ctx, `SELECT id::text FROM species WHERE (id::text=$1 OR slug=$1) AND status IN('draft','archived') FOR UPDATE`, v).Scan(&sid)
	if errors.Is(e, pgx.ErrNoRows) {
		return Record{}, ErrSpeciesNotFound
	}
	if e != nil {
		return Record{}, e
	}
	quality, e := loadSubmissionQuality(ctx, tx, sid)
	if e != nil {
		return Record{}, e
	}
	if e = quality.validate(); e != nil {
		return Record{}, e
	}
	var id string
	e = tx.QueryRow(ctx, `INSERT INTO audit_records(entity_type,entity_id,action,status,submitter_id)VALUES('species',$1::uuid,'publish','pending',NULLIF($2,'')::uuid)RETURNING id::text`, sid, submitterID).Scan(&id)
	if e != nil {
		return Record{}, e
	}
	_, e = tx.Exec(ctx, `UPDATE species SET status='pending_review',published_at=NULL WHERE id=$1::uuid`, sid)
	if e != nil {
		return Record{}, e
	}
	if e = tx.Commit(ctx); e != nil {
		return Record{}, e
	}
	return scan(r.pool.QueryRow(ctx, selectSQL+` WHERE a.id::text=$1`, id))
}

func (r *PostgresRepository) SubmitPathway(ctx context.Context, value, submitterID string) (Record, error) {
	tx, err := r.pool.Begin(ctx)
	if err != nil {
		return Record{}, err
	}
	defer tx.Rollback(ctx)
	var id string
	var description, evidence, source string
	var inputs, outputs []string
	err = tx.QueryRow(ctx, `SELECT id::text,COALESCE(description,''),input_compounds,output_compounds,COALESCE(evidence_summary,''),COALESCE(source_url,external_database||':'||external_id,'') FROM pathways WHERE (id::text=$1 OR code=$1) AND status IN('draft','archived') FOR UPDATE`, value).Scan(&id, &description, &inputs, &outputs, &evidence, &source)
	if errors.Is(err, pgx.ErrNoRows) {
		return Record{}, ErrPathwayNotFound
	}
	if err != nil {
		return Record{}, err
	}
	missing := []string{}
	if strings.TrimSpace(description) == "" {
		missing = append(missing, "通路描述")
	}
	if len(inputs) == 0 {
		missing = append(missing, "输入化合物")
	}
	if len(outputs) == 0 {
		missing = append(missing, "输出化合物")
	}
	if strings.TrimSpace(evidence) == "" {
		missing = append(missing, "证据摘要")
	}
	if strings.Trim(strings.TrimSpace(source), ":") == "" {
		missing = append(missing, "数据来源")
	}
	if len(missing) > 0 {
		return Record{}, &QualityGateError{Score: float64(5-len(missing)) * 20, Missing: missing}
	}
	var auditID string
	err = tx.QueryRow(ctx, `INSERT INTO audit_records(entity_type,entity_id,action,status,submitter_id) VALUES('pathway',$1::uuid,'publish','pending',NULLIF($2,'')::uuid) RETURNING id::text`, id, submitterID).Scan(&auditID)
	if err != nil {
		return Record{}, err
	}
	if _, err = tx.Exec(ctx, `UPDATE pathways SET status='pending_review',updated_at=NOW() WHERE id=$1::uuid`, id); err != nil {
		return Record{}, err
	}
	if err = tx.Commit(ctx); err != nil {
		return Record{}, err
	}
	return scan(r.pool.QueryRow(ctx, selectSQL+` WHERE a.id::text=$1`, auditID))
}

// Keep the assignment and comparison on the same PostgreSQL parameter type.
const updateSpeciesReviewSQL = `UPDATE species SET status=$2::varchar,
    published_at=CASE WHEN $2::varchar='published' THEN NOW() ELSE NULL END
    WHERE id=$1::uuid`

func (r *PostgresRepository) Review(ctx context.Context, id, reviewerID string, approve bool, comment string) (Record, error) {
	tx, e := r.pool.Begin(ctx)
	if e != nil {
		return Record{}, e
	}
	defer tx.Rollback(ctx)
	var entityID, entityType, status string
	e = tx.QueryRow(ctx, `SELECT entity_id::text,entity_type,status FROM audit_records WHERE id::text=$1 AND entity_type IN('species','pathway','evidence') FOR UPDATE`, id).Scan(&entityID, &entityType, &status)
	if errors.Is(e, pgx.ErrNoRows) {
		return Record{}, ErrNotFound
	}
	if e != nil {
		return Record{}, e
	}
	if status != "pending" {
		return Record{}, ErrInvalidState
	}
	if approve && entityType == "evidence" {
		if err := evidence.Publish(ctx, tx, id, reviewerID); err != nil {
			return Record{}, err
		}
	}
	if approve && entityType == "species" {
		quality, qualityErr := loadSubmissionQuality(ctx, tx, entityID)
		if qualityErr != nil {
			return Record{}, qualityErr
		}
		if qualityErr = quality.validate(); qualityErr != nil {
			return Record{}, qualityErr
		}
	}
	nextAudit, nextSpecies := "rejected", "draft"
	if approve {
		nextAudit, nextSpecies = "approved", "published"
	}
	_, e = tx.Exec(ctx, `UPDATE audit_records SET status=$2,comment=NULLIF($3,''),reviewed_at=NOW(),reviewer_id=NULLIF($4,'')::uuid WHERE id::text=$1`, id, nextAudit, comment, reviewerID)
	if e != nil {
		return Record{}, e
	}
	if entityType == "species" {
		_, e = tx.Exec(ctx, updateSpeciesReviewSQL, entityID, nextSpecies)
	} else if entityType == "pathway" {
		_, e = tx.Exec(ctx, `UPDATE pathways SET status=$2,updated_at=NOW() WHERE id=$1::uuid`, entityID, nextSpecies)
	}
	if e != nil {
		return Record{}, e
	}
	if e = tx.Commit(ctx); e != nil {
		return Record{}, e
	}
	return scan(r.pool.QueryRow(ctx, selectSQL+` WHERE a.id::text=$1`, id))
}
