package designproject

import (
	"context"
	"errors"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var ErrNotFound = errors.New("design project not found")
var ErrInvalidChassis = errors.New("chassis must be a published model organism")

type Repository interface {
	List(context.Context, string) ([]Project, error)
	Create(context.Context, string, Input) (Project, error)
	Update(context.Context, string, string, Input) (Project, error)
	Delete(context.Context, string, string) error
}

type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(pool *pgxpool.Pool) *PostgresRepository {
	return &PostgresRepository{pool: pool}
}

const projectFields = `p.id::text,p.name,p.target_type,p.target_value,COALESCE(p.objective,''),COALESCE(p.chassis_species_id::text,''),COALESCE(s.latin_name,''),COALESCE(s.chinese_name,''),p.status,p.risk_level,COALESCE(p.risk_summary,''),COALESCE(p.notes,''),p.created_at,p.updated_at`

func scan(row interface{ Scan(...any) error }) (Project, error) {
	var project Project
	err := row.Scan(&project.ID, &project.Name, &project.TargetType, &project.TargetValue, &project.Objective, &project.ChassisSpeciesID, &project.ChassisLatinName, &project.ChassisChineseName, &project.Status, &project.RiskLevel, &project.RiskSummary, &project.Notes, &project.CreatedAt, &project.UpdatedAt)
	return project, err
}

func (repository *PostgresRepository) List(ctx context.Context, ownerID string) ([]Project, error) {
	rows, err := repository.pool.Query(ctx, `SELECT `+projectFields+` FROM design_projects p LEFT JOIN species s ON s.id=p.chassis_species_id WHERE p.owner_id=$1::uuid ORDER BY p.updated_at DESC`, ownerID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	projects := []Project{}
	for rows.Next() {
		project, scanErr := scan(rows)
		if scanErr != nil {
			return nil, scanErr
		}
		projects = append(projects, project)
	}
	return projects, rows.Err()
}

func (repository *PostgresRepository) chassisRisk(ctx context.Context, speciesID string) (string, string, error) {
	if strings.TrimSpace(speciesID) == "" {
		return "unassessed", "尚未选择底盘菌，需在设计前完成安全评估。", nil
	}
	var safetyLevel string
	err := repository.pool.QueryRow(ctx, `SELECT COALESCE(safety_level,'') FROM species WHERE id::text=$1 AND status='published' AND is_model_organism=TRUE`, speciesID).Scan(&safetyLevel)
	if errors.Is(err, pgx.ErrNoRows) {
		return "", "", ErrInvalidChassis
	}
	if err != nil {
		return "", "", err
	}
	if strings.EqualFold(safetyLevel, "BSL-1") {
		return "low", "底盘菌标记为 BSL-1；具体设计仍需实验室生物安全复核。", nil
	}
	return "high", "底盘菌安全等级不是 BSL-1，设计进入专家审核前不得执行。", nil
}

func (repository *PostgresRepository) Create(ctx context.Context, ownerID string, input Input) (Project, error) {
	riskLevel, riskSummary, err := repository.chassisRisk(ctx, input.ChassisSpeciesID)
	if err != nil {
		return Project{}, err
	}
	return scan(repository.pool.QueryRow(ctx, `WITH inserted AS (
		INSERT INTO design_projects(owner_id,name,target_type,target_value,objective,chassis_species_id,risk_level,risk_summary,notes)
		VALUES($1::uuid,$2,$3,$4,NULLIF($5,''),NULLIF($6,'')::uuid,$7,$8,NULLIF($9,'')) RETURNING *
	) SELECT `+projectFields+` FROM inserted p LEFT JOIN species s ON s.id=p.chassis_species_id`, ownerID, input.Name, input.TargetType, input.TargetValue, input.Objective, input.ChassisSpeciesID, riskLevel, riskSummary, input.Notes))
}

func (repository *PostgresRepository) Update(ctx context.Context, ownerID, projectID string, input Input) (Project, error) {
	riskLevel, riskSummary, err := repository.chassisRisk(ctx, input.ChassisSpeciesID)
	if err != nil {
		return Project{}, err
	}
	project, err := scan(repository.pool.QueryRow(ctx, `WITH updated AS (
		UPDATE design_projects SET name=$3,target_type=$4,target_value=$5,objective=NULLIF($6,''),chassis_species_id=NULLIF($7,'')::uuid,risk_level=$8,risk_summary=$9,notes=NULLIF($10,''),updated_at=NOW()
		WHERE id::text=$1 AND owner_id=$2::uuid AND status='draft' RETURNING *
	) SELECT `+projectFields+` FROM updated p LEFT JOIN species s ON s.id=p.chassis_species_id`, projectID, ownerID, input.Name, input.TargetType, input.TargetValue, input.Objective, input.ChassisSpeciesID, riskLevel, riskSummary, input.Notes))
	if errors.Is(err, pgx.ErrNoRows) {
		return Project{}, ErrNotFound
	}
	return project, err
}

func (repository *PostgresRepository) Delete(ctx context.Context, ownerID, projectID string) error {
	result, err := repository.pool.Exec(ctx, `DELETE FROM design_projects WHERE id::text=$1 AND owner_id=$2::uuid AND status='draft'`, projectID, ownerID)
	if err != nil {
		return err
	}
	if result.RowsAffected() == 0 {
		return ErrNotFound
	}
	return nil
}
