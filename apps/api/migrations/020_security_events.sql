CREATE TABLE IF NOT EXISTS security_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_type VARCHAR(80) NOT NULL,
    outcome VARCHAR(40) NOT NULL,
    action TEXT NOT NULL,
    actor_id UUID REFERENCES users(id) ON DELETE SET NULL,
    client_ip INET,
    request_id VARCHAR(128),
    details JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_security_events_created_at ON security_events(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_security_events_type_outcome_created ON security_events(event_type, outcome, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_security_events_actor_created ON security_events(actor_id, created_at DESC) WHERE actor_id IS NOT NULL;
