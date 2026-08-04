ALTER TABLE pathways DROP CONSTRAINT pathways_status_check;
ALTER TABLE pathways ADD CONSTRAINT pathways_status_check
    CHECK (status IN ('draft', 'pending_review', 'published', 'archived'));

CREATE INDEX idx_audit_records_entity_pending
    ON audit_records(entity_type, status, submitted_at DESC);
