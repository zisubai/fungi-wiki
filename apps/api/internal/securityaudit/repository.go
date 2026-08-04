package securityaudit

import (
	"context"
	"encoding/json"
	"time"

	"github.com/jackc/pgx/v5/pgxpool"
)

type Repository interface {
	Record(context.Context, EventInput) error
	List(context.Context, ListFilter) (Page, error)
	VerifyIntegrity(context.Context) (IntegrityResult, error)
}

func (repository *PostgresRepository) Cleanup(ctx context.Context, before time.Time) (int64, error) {
	var deleted int64
	err := repository.pool.QueryRow(ctx, `SELECT cleanup_expired_security_events($1)`, before).Scan(&deleted)
	return deleted, err
}

type PostgresRepository struct{ pool *pgxpool.Pool }

func NewPostgresRepository(pool *pgxpool.Pool) *PostgresRepository {
	return &PostgresRepository{pool: pool}
}

func (repository *PostgresRepository) Record(ctx context.Context, input EventInput) error {
	details, err := json.Marshal(input.Details)
	if err != nil {
		return err
	}
	_, err = repository.pool.Exec(ctx, `INSERT INTO security_events(event_type,outcome,action,actor_id,client_ip,request_id,details)
		VALUES($1,$2,$3,NULLIF($4,'')::uuid,NULLIF($5,'')::inet,NULLIF($6,''),$7::jsonb)`,
		input.EventType, input.Outcome, input.Action, input.ActorID, input.ClientIP, input.RequestID, details)
	return err
}

func (repository *PostgresRepository) List(ctx context.Context, filter ListFilter) (Page, error) {
	if filter.Limit <= 0 || filter.Limit > 100 {
		filter.Limit = 20
	}
	if filter.Offset < 0 {
		filter.Offset = 0
	}
	page := Page{Items: []Event{}, Limit: filter.Limit, Offset: filter.Offset}
	err := repository.pool.QueryRow(ctx, `SELECT COUNT(*) FROM security_events WHERE ($1='' OR event_type=$1) AND ($2='' OR outcome=$2)`, filter.EventType, filter.Outcome).Scan(&page.Total)
	if err != nil {
		return page, err
	}
	rows, err := repository.pool.Query(ctx, `SELECT e.id::text,e.event_type,e.outcome,e.action,COALESCE(e.actor_id::text,''),COALESCE(u.email,''),COALESCE(host(e.client_ip),''),COALESCE(e.request_id,''),e.details,e.created_at
		FROM security_events e LEFT JOIN users u ON u.id=e.actor_id
		WHERE ($1='' OR e.event_type=$1) AND ($2='' OR e.outcome=$2)
		ORDER BY e.created_at DESC LIMIT $3 OFFSET $4`, filter.EventType, filter.Outcome, filter.Limit, filter.Offset)
	if err != nil {
		return page, err
	}
	defer rows.Close()
	for rows.Next() {
		var item Event
		var details []byte
		if err = rows.Scan(&item.ID, &item.EventType, &item.Outcome, &item.Action, &item.ActorID, &item.ActorEmail, &item.ClientIP, &item.RequestID, &details, &item.CreatedAt); err != nil {
			return page, err
		}
		_ = json.Unmarshal(details, &item.Details)
		page.Items = append(page.Items, item)
	}
	return page, rows.Err()
}

func (repository *PostgresRepository) VerifyIntegrity(ctx context.Context) (IntegrityResult, error) {
	result := IntegrityResult{Valid: true, CheckedAt: time.Now().UTC()}
	err := repository.pool.QueryRow(ctx, `WITH ordered AS (
		SELECT id,previous_hash,event_hash,
			calculate_security_event_hash(previous_hash,id,event_type,outcome,action,actor_id,client_ip,request_id,details,created_at) AS expected_hash,
			LAG(event_hash) OVER (ORDER BY chain_sequence) AS expected_previous_hash,
			ROW_NUMBER() OVER (ORDER BY chain_sequence) AS row_number
		FROM security_events
	), summary AS (
		SELECT COUNT(*)::int AS checked_events,
			(ARRAY_AGG(id::text ORDER BY row_number) FILTER (
				WHERE event_hash IS DISTINCT FROM expected_hash
				OR (row_number > 1 AND previous_hash IS DISTINCT FROM expected_previous_hash)
			))[1] AS broken_event_id
		FROM ordered
	)
	SELECT checked_events,COALESCE(broken_event_id,'') FROM summary`).Scan(&result.CheckedEvents, &result.BrokenEventID)
	if err != nil {
		return IntegrityResult{}, err
	}
	result.Valid = result.BrokenEventID == ""
	return result, nil
}
