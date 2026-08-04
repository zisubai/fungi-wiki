CREATE TABLE species_source_records (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    species_id UUID NOT NULL REFERENCES species(id) ON DELETE CASCADE,
    source_name VARCHAR(80) NOT NULL,
    external_id VARCHAR(160) NOT NULL,
    source_url TEXT NOT NULL,
    original_scientific_name VARCHAR(255) NOT NULL,
    original_summary TEXT,
    localized_summary TEXT,
    raw_payload JSONB NOT NULL DEFAULT '{}'::JSONB,
    retrieved_at TIMESTAMPTZ NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE(source_name, external_id)
);

CREATE INDEX idx_species_source_records_species
    ON species_source_records(species_id, source_name);

CREATE TABLE species_import_conflicts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    batch_id UUID NOT NULL REFERENCES import_batches(id) ON DELETE CASCADE,
    species_id UUID REFERENCES species(id) ON DELETE SET NULL,
    source_name VARCHAR(80) NOT NULL,
    external_id VARCHAR(160),
    conflict_type VARCHAR(80) NOT NULL,
    incoming_data JSONB NOT NULL DEFAULT '{}'::JSONB,
    status VARCHAR(40) NOT NULL DEFAULT 'pending',
    resolution_note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMPTZ,
    CONSTRAINT species_import_conflicts_status_check
        CHECK (status IN ('pending','accepted','rejected'))
);

CREATE INDEX idx_species_import_conflicts_pending
    ON species_import_conflicts(status, created_at DESC);

ALTER TABLE import_batches
    ADD COLUMN IF NOT EXISTS source_type VARCHAR(80) NOT NULL DEFAULT 'file',
    ADD COLUMN IF NOT EXISTS conflict_rows INTEGER NOT NULL DEFAULT 0;

ALTER TABLE import_rows DROP CONSTRAINT IF EXISTS import_rows_status_check;
ALTER TABLE import_rows ADD CONSTRAINT import_rows_status_check
    CHECK (status IN ('imported', 'conflict', 'failed'));
