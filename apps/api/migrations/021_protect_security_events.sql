CREATE OR REPLACE FUNCTION protect_security_events_from_mutation()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'DELETE' AND current_setting('app.security_event_retention_cleanup', TRUE) = 'on' THEN
        RETURN OLD;
    END IF;
    RAISE EXCEPTION 'security events are append-only; direct % is not allowed', TG_OP
        USING ERRCODE = '55000';
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_protect_security_events_from_mutation ON security_events;
CREATE TRIGGER trg_protect_security_events_from_mutation
BEFORE UPDATE OR DELETE ON security_events
FOR EACH ROW EXECUTE FUNCTION protect_security_events_from_mutation();

CREATE OR REPLACE FUNCTION cleanup_expired_security_events(p_before TIMESTAMPTZ)
RETURNS BIGINT AS $$
DECLARE
    deleted_count BIGINT;
BEGIN
    PERFORM set_config('app.security_event_retention_cleanup', 'on', TRUE);
    DELETE FROM security_events WHERE created_at < p_before;
    GET DIAGNOSTICS deleted_count = ROW_COUNT;
    RETURN deleted_count;
END;
$$ LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp;

REVOKE ALL ON FUNCTION cleanup_expired_security_events(TIMESTAMPTZ) FROM PUBLIC;
