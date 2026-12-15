-- Pending submissions stay out of the published relation tables.
ALTER TABLE audit_records ADD COLUMN evidence_submission JSONB;
CREATE INDEX audit_pending_evidence_species ON audit_records ((evidence_submission->>'speciesId'))
    WHERE entity_type='evidence' AND status='pending';
