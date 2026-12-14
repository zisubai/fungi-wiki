-- One-time data import for the local 019 schema. On current databases use
-- migration 084 directly. No schema changes or migration bookkeeping here.
\set ON_ERROR_STOP on
BEGIN;
SELECT pg_advisory_xact_lock(672019031);
DO $$
BEGIN
  IF (SELECT max(name) FROM schema_migrations) IS DISTINCT FROM '019_complete_catalog_function_links.sql'
     OR to_regclass('species_source_records') IS NOT NULL THEN
    RAISE EXCEPTION 'This import is only for schema 019';
  END IF;
  IF EXISTS (SELECT 1 FROM import_batches WHERE source_filename='084_unite_fungi_batch_001.sql') THEN
    RAISE EXCEPTION 'UNITE 001 already imported';
  END IF;
END $$;

-- Stage the columns introduced in 027, preserving source metadata privately
-- in the 019 import log. Published species must retain their prior evidence.
CREATE TEMP TABLE species_source_records (
  species_id uuid NOT NULL, source_name text NOT NULL, external_id text NOT NULL,
  source_url text NOT NULL, original_scientific_name text NOT NULL,
  localized_summary text NOT NULL, raw_payload jsonb NOT NULL, retrieved_at timestamptz NOT NULL,
  PRIMARY KEY (source_name,external_id)
) ON COMMIT DROP;

\ir ../apps/api/migrations/088_unite_fungi_batch_001.sql

WITH batch AS (
  INSERT INTO import_batches (entity_type,source_filename,total_rows,success_rows,status,completed_at)
  SELECT 'species_source_records','084_unite_fungi_batch_001.sql',count(*),count(*),'completed',now()
  FROM species_source_records
  RETURNING id
)
INSERT INTO import_rows (batch_id,row_number,species_id,status,raw_data)
SELECT b.id,row_number() OVER (ORDER BY r.external_id),s.id,'imported',
       jsonb_build_object('slug',s.slug,'latinName',s.latin_name,'organismType',s.organism_type,
                          'externalSource',r.source_name,'externalId',r.external_id,
                          'sourceUrl',r.source_url,'localizedSummary',r.localized_summary,
                          'originalScientificName',r.original_scientific_name,
                          'retrievedAt',r.retrieved_at,'rawPayload',r.raw_payload)
FROM batch b CROSS JOIN species_source_records r JOIN species s ON s.id=r.species_id;

DO $$
BEGIN
  IF (SELECT count(*) FROM unite001_target WHERE is_new) <> 100
     OR EXISTS (SELECT 1 FROM unite001_target t WHERE t.is_new AND NOT EXISTS (
        SELECT 1 FROM species s JOIN species_source_records e ON e.species_id=s.id
        WHERE s.id=t.species_id AND s.status='draft' AND s.organism_type='fungi'
     )) THEN
    RAISE EXCEPTION 'Expected 100 new fungus drafts with UNITE sources. Check name collisions.';
  END IF;
END $$;
COMMIT;
