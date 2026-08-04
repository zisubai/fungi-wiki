ALTER TABLE import_batches
    ADD COLUMN IF NOT EXISTS skipped_rows INTEGER NOT NULL DEFAULT 0;

ALTER TABLE import_rows DROP CONSTRAINT IF EXISTS import_rows_status_check;
ALTER TABLE import_rows ADD CONSTRAINT import_rows_status_check
    CHECK (status IN ('imported', 'skipped', 'conflict', 'failed'));

UPDATE species_import_conflicts c
SET status='rejected',
    resolution_note='相同 NCBI TaxID 的重复采集，未覆盖现有数据',
    resolved_at=NOW()
WHERE c.status='pending'
  AND c.source_name='NCBI Taxonomy'
  AND EXISTS (
      SELECT 1 FROM species_source_records s
      WHERE s.source_name=c.source_name
        AND s.external_id=c.external_id
        AND s.species_id=c.species_id
  );
