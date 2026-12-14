-- psql -X -v publish=1 -v first=1 -v last=100 -f scripts/publish-basic-catalog.sql
-- Batch boundaries are based on the immutable, sorted manifest.
\set ON_ERROR_STOP on
\if :{?publish}
\else
\set publish 0
\endif
BEGIN;
SET LOCAL lock_timeout='5s';
SELECT pg_advisory_xact_lock(672019031);
CREATE TEMP TABLE matches (
  slug text PRIMARY KEY, latin text, cn text, ncbi bigint, inat bigint, dois text,
  decision text, family text, genus text
) ON COMMIT DROP;
\copy matches FROM 'docs/unite/full/catalog-matches.csv' WITH (FORMAT csv, HEADER)
DO $$
BEGIN
  IF (SELECT count(*) FROM matches) <> 37225 OR
     (SELECT count(*) FROM matches WHERE decision='catalog') <> 28880 THEN
     RAISE EXCEPTION 'Check catalog manifest';
  END IF;
END $$;
CREATE TEMP TABLE batch ON COMMIT DROP AS
SELECT * FROM (SELECT *,row_number() OVER(ORDER BY slug COLLATE "C") AS pos
  FROM matches WHERE decision='catalog') x WHERE pos BETWEEN :first AND :last;
ANALYZE batch;
CREATE TEMP TABLE ready ON COMMIT DROP AS
SELECT s.id, s.summary AS previous, m.*, r.source_url,
  concat('基础百科 · ', m.latin, ' 属于 ', m.family, ' 科的 ', m.genus, ' 属。', chr(10),
    s.summary, chr(10), r.source_url,
    CASE WHEN m.ncbi IS NOT NULL THEN chr(10)||'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id='||m.ncbi END,
    CASE WHEN m.inat IS NOT NULL THEN chr(10)||'https://www.inaturalist.org/taxa/'||m.inat END,
    CASE WHEN m.dois IS NOT NULL THEN chr(10)||'https://doi.org/'||replace(m.dois,' ',chr(10)||'https://doi.org/') END) AS description
FROM batch m JOIN species s ON s.slug=m.slug AND s.latin_name=m.latin
JOIN species_source_records r ON r.species_id=s.id AND r.source_name='UNITE'
WHERE s.status='draft' AND s.organism_type='fungi' AND NOT s.is_model_organism
  AND s.created_at >= (SELECT applied_at FROM schema_migrations WHERE name='087_aim_fungi_batch_002.sql')
  AND s.safety_level IS NULL AND coalesce(s.chinese_name,'')=''
  AND s.summary LIKE '%UNITE%' AND s.summary LIKE '%'||m.family||'%'
  AND r.source_url LIKE 'https://doi.org/10.15156/BIO/SH%'
  AND coalesce(m.ncbi,m.inat)>0
  AND NOT EXISTS (SELECT FROM species_source_records u WHERE u.species_id=s.id AND u.id<>r.id)
  AND NOT EXISTS (SELECT FROM evidences e WHERE e.species_id=s.id)
  AND NOT EXISTS (SELECT FROM species_functions f WHERE f.species_id=s.id)
  AND NOT EXISTS (SELECT FROM culture_conditions c WHERE c.species_id=s.id)
  AND NOT EXISTS (SELECT FROM application_cases a WHERE a.species_id=s.id)
  AND NOT EXISTS (SELECT FROM species_profiles p WHERE p.species_id=s.id)
  AND NOT EXISTS (SELECT FROM audit_records a WHERE a.entity_type='species' AND a.entity_id=s.id)
FOR UPDATE OF s;
SELECT count(*) AS eligible,count(cn) AS chinese,count(dois) AS references FROM ready;
DO $$
BEGIN
  IF (SELECT count(*) FROM ready)<>(SELECT count(*) FROM batch) THEN
    RAISE EXCEPTION 'Batch differs from approved manifest';
  END IF;
END $$;
INSERT INTO species_source_records(species_id,source_name,external_id,source_url,
  original_scientific_name,original_summary,localized_summary,raw_payload,retrieved_at)
SELECT id,'Basic catalog 2026-12-14',slug,source_url,latin,previous,description,
  to_jsonb(ready)-'previous'-'description',now() FROM ready;
UPDATE species s SET status='published',published_at=now(),updated_at=now(),
 chinese_name=b.cn,summary=b.description FROM ready b WHERE s.id=b.id;
\if :publish
COMMIT;
\else
ROLLBACK;
\endif
