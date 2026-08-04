CREATE OR REPLACE FUNCTION calculate_security_event_hash(
    p_previous_hash BYTEA,
    p_id UUID,
    p_event_type TEXT,
    p_outcome TEXT,
    p_action TEXT,
    p_actor_id UUID,
    p_client_ip INET,
    p_request_id TEXT,
    p_details JSONB,
    p_created_at TIMESTAMPTZ
) RETURNS BYTEA AS $$
    SELECT digest(jsonb_build_array(
        1,
        encode(p_previous_hash, 'hex'),
        p_id,
        p_event_type,
        p_outcome,
        p_action,
        p_actor_id,
        p_client_ip,
        p_request_id,
        p_details,
        EXTRACT(EPOCH FROM p_created_at)
    )::TEXT, 'sha256');
$$ LANGUAGE SQL IMMUTABLE PARALLEL SAFE;

ALTER TABLE security_events
    ADD COLUMN IF NOT EXISTS chain_sequence BIGINT,
    ADD COLUMN IF NOT EXISTS previous_hash BYTEA,
    ADD COLUMN IF NOT EXISTS event_hash BYTEA;

DROP TRIGGER IF EXISTS trg_protect_security_events_from_mutation ON security_events;

DO $$
DECLARE
    item security_events%ROWTYPE;
    chain_hash BYTEA := NULL;
    sequence_number BIGINT := 0;
BEGIN
    FOR item IN SELECT * FROM security_events ORDER BY created_at, id LOOP
        sequence_number := sequence_number + 1;
        UPDATE security_events
        SET chain_sequence = sequence_number,
            previous_hash = chain_hash,
            event_hash = calculate_security_event_hash(
                chain_hash, item.id, item.event_type, item.outcome, item.action,
                item.actor_id, item.client_ip, item.request_id, item.details, item.created_at
            )
        WHERE id = item.id
        RETURNING event_hash INTO chain_hash;
    END LOOP;
END;
$$;

ALTER TABLE security_events
    ALTER COLUMN chain_sequence SET NOT NULL,
    ALTER COLUMN event_hash SET NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS idx_security_events_chain_sequence
ON security_events(chain_sequence);

CREATE OR REPLACE FUNCTION chain_security_event_hash()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM pg_advisory_xact_lock(672019032);
    SELECT chain_sequence, event_hash INTO NEW.chain_sequence, NEW.previous_hash
    FROM security_events
    ORDER BY chain_sequence DESC
    LIMIT 1;
    NEW.chain_sequence = COALESCE(NEW.chain_sequence, 0) + 1;
    NEW.event_hash = calculate_security_event_hash(
        NEW.previous_hash, NEW.id, NEW.event_type, NEW.outcome, NEW.action,
        NEW.actor_id, NEW.client_ip, NEW.request_id, NEW.details, NEW.created_at
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_chain_security_event_hash ON security_events;
CREATE TRIGGER trg_chain_security_event_hash
BEFORE INSERT ON security_events
FOR EACH ROW EXECUTE FUNCTION chain_security_event_hash();

CREATE TRIGGER trg_protect_security_events_from_mutation
BEFORE UPDATE OR DELETE ON security_events
FOR EACH ROW EXECUTE FUNCTION protect_security_events_from_mutation();

CREATE OR REPLACE FUNCTION cleanup_expired_security_events(p_before TIMESTAMPTZ)
RETURNS BIGINT AS $$
DECLARE
    deleted_count BIGINT;
BEGIN
    PERFORM pg_advisory_xact_lock(672019032);
    PERFORM set_config('app.security_event_retention_cleanup', 'on', TRUE);
    DELETE FROM security_events WHERE created_at < p_before;
    GET DIAGNOSTICS deleted_count = ROW_COUNT;
    PERFORM set_config('app.security_event_retention_cleanup', 'off', TRUE);
    RETURN deleted_count;
EXCEPTION WHEN OTHERS THEN
    PERFORM set_config('app.security_event_retention_cleanup', 'off', TRUE);
    RAISE;
END;
$$ LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp;

REVOKE ALL ON FUNCTION cleanup_expired_security_events(TIMESTAMPTZ) FROM PUBLIC;

CREATE INDEX IF NOT EXISTS idx_security_events_hash ON security_events(event_hash);
