package importjob

import (
	"context"
	"encoding/json"
	"fmt"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

type Repository interface {
	Import(context.Context, string, []SpeciesRow) (Batch, error)
	ImportFromSource(context.Context, string, string, []SpeciesRow) (Batch, error)
	List(context.Context, int) ([]Batch, error)
}

type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(pool *pgxpool.Pool) *PostgresRepository { return &PostgresRepository{pool} }

func (repo *PostgresRepository) Import(ctx context.Context, filename string, rows []SpeciesRow) (Batch, error) {
	return repo.ImportFromSource(ctx, filename, "file", rows)
}

func (repo *PostgresRepository) ImportFromSource(ctx context.Context, filename, sourceType string, rows []SpeciesRow) (Batch, error) {
	tx, err := repo.pool.Begin(ctx)
	if err != nil {
		return Batch{}, err
	}
	defer tx.Rollback(ctx)
	var batch Batch
	err = tx.QueryRow(ctx, `INSERT INTO import_batches(source_filename,source_type,total_rows) VALUES($1,$2,$3) RETURNING id::text,source_filename,source_type,total_rows,success_rows,failed_rows,conflict_rows,skipped_rows,status,created_at,completed_at`, filename, sourceType, len(rows)).Scan(&batch.ID, &batch.SourceFilename, &batch.SourceType, &batch.TotalRows, &batch.SuccessRows, &batch.FailedRows, &batch.ConflictRows, &batch.SkippedRows, &batch.Status, &batch.CreatedAt, &batch.CompletedAt)
	if err != nil {
		return Batch{}, err
	}
	batch.Rows = make([]RowResult, 0, len(rows))
	for _, row := range rows {
		result := RowResult{RowNumber: row.RowNumber, Slug: row.Slug, Status: "failed", Errors: append([]string{}, row.Errors...)}
		var existingSpeciesID string
		var sameSourceRecord bool
		if len(result.Errors) == 0 {
			err = tx.QueryRow(ctx, `SELECT id::text FROM species WHERE slug=$1 OR LOWER(latin_name)=LOWER($2) LIMIT 1`, row.Slug, row.LatinName).Scan(&existingSpeciesID)
			if err != nil && err != pgx.ErrNoRows {
				return Batch{}, err
			}
			if row.ExternalSource != "" && row.ExternalID != "" {
				var sourceSpeciesID string
				sourceErr := tx.QueryRow(ctx, `SELECT species_id::text FROM species_source_records WHERE source_name=$1 AND external_id=$2`, row.ExternalSource, row.ExternalID).Scan(&sourceSpeciesID)
				if sourceErr != nil && sourceErr != pgx.ErrNoRows {
					return Batch{}, sourceErr
				}
				if sourceErr == nil {
					existingSpeciesID = sourceSpeciesID
					sameSourceRecord = true
				}
			}
		}
		tagIDs := []string{}
		if len(result.Errors) == 0 && existingSpeciesID == "" {
			for _, code := range row.FunctionTags {
				var id string
				e := tx.QueryRow(ctx, `SELECT id::text FROM function_tags WHERE code=$1 OR name=$1`, code).Scan(&id)
				if e == pgx.ErrNoRows {
					result.Errors = append(result.Errors, fmt.Sprintf("功能标签不存在：%s", code))
					continue
				}
				if e != nil {
					return Batch{}, e
				}
				tagIDs = append(tagIDs, id)
			}
		}
		var speciesID string
		if len(result.Errors) == 0 && sameSourceRecord {
			result.Status = "skipped"
			result.Errors = append(result.Errors, "相同来源编号已存在，已跳过")
			speciesID = existingSpeciesID
		}
		if len(result.Errors) == 0 && existingSpeciesID != "" {
			result.Status = "conflict"
			result.Errors = append(result.Errors, "现有菌种与导入记录重复，已进入冲突审核")
			raw, _ := json.Marshal(row)
			_, err = tx.Exec(ctx, `INSERT INTO species_import_conflicts(batch_id,species_id,source_name,external_id,conflict_type,incoming_data) VALUES($1::uuid,$2::uuid,$3,NULLIF($4,''),'duplicate_or_changed',$5::jsonb)`, batch.ID, existingSpeciesID, fallback(row.ExternalSource, sourceType), row.ExternalID, string(raw))
			if err != nil {
				return Batch{}, err
			}
			speciesID = existingSpeciesID
		}
		if len(result.Errors) == 0 {
			var taxonomyID string
			if row.Kingdom != "" || row.Phylum != "" || row.ClassName != "" || row.OrderName != "" || row.Family != "" || row.Genus != "" {
				err = tx.QueryRow(ctx, `INSERT INTO taxonomies(kingdom,phylum,class_name,order_name,family,genus,species_epithet,full_path,source) VALUES(NULLIF($1,''),NULLIF($2,''),NULLIF($3,''),NULLIF($4,''),NULLIF($5,''),NULLIF($6,''),NULLIF($7,''),NULLIF($8,''),NULLIF($9,'')) RETURNING id::text`, row.Kingdom, row.Phylum, row.ClassName, row.OrderName, row.Family, row.Genus, speciesEpithet(row.LatinName), taxonomyPath(row), row.ExternalSource).Scan(&taxonomyID)
				if err != nil {
					return Batch{}, err
				}
			}
			err = tx.QueryRow(ctx, `INSERT INTO species(slug,latin_name,chinese_name,taxonomy_id,strain_number,organism_type,source_environment,safety_level,is_model_organism,summary,status,published_at) VALUES($1,$2,NULLIF($3,''),NULLIF($4,'')::uuid,NULLIF($5,''),$6,NULLIF($7,''),NULLIF($8,''),$9,NULLIF($10,''),'pending_review',NULL) RETURNING id::text`, row.Slug, row.LatinName, row.ChineseName, taxonomyID, row.StrainNumber, row.OrganismType, row.SourceEnvironment, row.SafetyLevel, row.IsModelOrganism, firstNonEmpty(row.LocalizedSummary, row.Summary)).Scan(&speciesID)
			if err != nil {
				return Batch{}, err
			}
			for _, tagID := range tagIDs {
				if _, err = tx.Exec(ctx, `INSERT INTO species_functions(species_id,function_tag_id)VALUES($1::uuid,$2::uuid)`, speciesID, tagID); err != nil {
					return Batch{}, err
				}
			}
			for _, alias := range row.Aliases {
				if _, err = tx.Exec(ctx, `INSERT INTO species_aliases(species_id,alias_name,alias_type)VALUES($1::uuid,$2,'synonym')`, speciesID, alias); err != nil {
					return Batch{}, err
				}
			}
			if row.MediumName != "" || row.TemperatureMin != nil || row.TemperatureMax != nil || row.PHMin != nil || row.PHMax != nil || row.OxygenRequirement != "" || row.CultureTime != "" {
				if _, err = tx.Exec(ctx, `INSERT INTO culture_conditions(species_id,medium_name,temperature_min,temperature_max,ph_min,ph_max,oxygen_requirement,culture_time)VALUES($1::uuid,NULLIF($2,''),$3,$4,$5,$6,NULLIF($7,''),NULLIF($8,''))`, speciesID, row.MediumName, row.TemperatureMin, row.TemperatureMax, row.PHMin, row.PHMax, row.OxygenRequirement, row.CultureTime); err != nil {
					return Batch{}, err
				}
			}
			if _, err = tx.Exec(ctx, `INSERT INTO audit_records(entity_type,entity_id,action,status,comment)VALUES('species',$1::uuid,'import_publish','pending','批量导入，等待审核')`, speciesID); err != nil {
				return Batch{}, err
			}
			if row.ExternalSource != "" && row.ExternalID != "" {
				rawPayload, _ := json.Marshal(row.RawPayload)
				retrievedAt := row.RetrievedAt
				if retrievedAt == nil {
					now := batch.CreatedAt
					retrievedAt = &now
				}
				_, err = tx.Exec(ctx, `INSERT INTO species_source_records(species_id,source_name,external_id,source_url,original_scientific_name,original_summary,localized_summary,raw_payload,retrieved_at) VALUES($1::uuid,$2,$3,$4,$5,NULLIF($6,''),NULLIF($7,''),$8::jsonb,$9)`, speciesID, row.ExternalSource, row.ExternalID, row.SourceURL, row.LatinName, row.OriginalSummary, row.LocalizedSummary, string(rawPayload), retrievedAt)
				if err != nil {
					return Batch{}, err
				}
			}
			result.Status = "imported"
		}
		raw, _ := json.Marshal(row)
		errorMessage := strings.Join(result.Errors, "；")
		if _, err = tx.Exec(ctx, `INSERT INTO import_rows(batch_id,row_number,raw_data,species_id,status,error_message)VALUES($1::uuid,$2,$3::jsonb,NULLIF($4,'')::uuid,$5,NULLIF($6,''))`, batch.ID, row.RowNumber, string(raw), speciesID, result.Status, errorMessage); err != nil {
			return Batch{}, err
		}
		if result.Status == "imported" {
			batch.SuccessRows++
		} else if result.Status == "skipped" {
			batch.SkippedRows++
		} else if result.Status == "conflict" {
			batch.ConflictRows++
		} else {
			batch.FailedRows++
		}
		batch.Rows = append(batch.Rows, result)
	}
	_, err = tx.Exec(ctx, `UPDATE import_batches SET success_rows=$2,failed_rows=$3,conflict_rows=$4,skipped_rows=$5,status='completed',completed_at=NOW() WHERE id=$1::uuid`, batch.ID, batch.SuccessRows, batch.FailedRows, batch.ConflictRows, batch.SkippedRows)
	if err != nil {
		return Batch{}, err
	}
	if err = tx.Commit(ctx); err != nil {
		return Batch{}, err
	}
	batch.Status = "completed"
	return batch, nil
}

func (repo *PostgresRepository) List(ctx context.Context, limit int) ([]Batch, error) {
	if limit <= 0 || limit > 100 {
		limit = 20
	}
	rows, err := repo.pool.Query(ctx, `SELECT id::text,source_filename,source_type,total_rows,success_rows,failed_rows,conflict_rows,skipped_rows,status,created_at,completed_at FROM import_batches ORDER BY created_at DESC LIMIT $1`, limit)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	items := []Batch{}
	for rows.Next() {
		var x Batch
		if err = rows.Scan(&x.ID, &x.SourceFilename, &x.SourceType, &x.TotalRows, &x.SuccessRows, &x.FailedRows, &x.ConflictRows, &x.SkippedRows, &x.Status, &x.CreatedAt, &x.CompletedAt); err != nil {
			return nil, err
		}
		items = append(items, x)
	}
	return items, rows.Err()
}

func fallback(value, defaultValue string) string {
	if strings.TrimSpace(value) != "" {
		return value
	}
	return defaultValue
}

func firstNonEmpty(values ...string) string {
	for _, value := range values {
		if strings.TrimSpace(value) != "" {
			return value
		}
	}
	return ""
}

func speciesEpithet(name string) string {
	parts := strings.Fields(name)
	if len(parts) < 2 {
		return ""
	}
	return parts[len(parts)-1]
}

func taxonomyPath(row SpeciesRow) string {
	values := []string{row.Kingdom, row.Phylum, row.ClassName, row.OrderName, row.Family, row.Genus, row.LatinName}
	path := make([]string, 0, len(values))
	for _, value := range values {
		if strings.TrimSpace(value) != "" {
			path = append(path, value)
		}
	}
	return strings.Join(path, " > ")
}
