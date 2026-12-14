-- From repository root: psql -X -f scripts/import-unite-full.sql
-- UNITE Community, Abarenkov K (2024), PlutoF via GBIF, CC BY 4.0.
-- doi:10.15468/mkpcy3. Named fungal subset; see docs/unite/full/README.md.
\set ON_ERROR_STOP on
BEGIN;
SELECT pg_advisory_xact_lock(672019031);
SET LOCAL work_mem='32MB';
CREATE TEMP TABLE incoming (
  taxon_id text PRIMARY KEY, latin text UNIQUE NOT NULL, scientific text NOT NULL,
  slug text NOT NULL, phylum text, class_name text, order_name text, family text,
  sh text[] NOT NULL CHECK (cardinality(sh)>0), other_names text[] NOT NULL
) ON COMMIT DROP;
\copy incoming FROM PROGRAM 'gzip -dc docs/unite/full/unite-fungi.tsv.gz' WITH (FORMAT csv, HEADER, DELIMITER E'\t')
ANALYZE incoming;
DO $$
BEGIN
  IF (SELECT count(*) FROM incoming)<>37455 OR
     (SELECT count(DISTINCT code) FROM incoming,unnest(sh) code)<>61047 OR
     (SELECT count(DISTINCT slug) FROM incoming)<>37453 THEN
    RAISE EXCEPTION 'Unexpected UNITE snapshot';
  END IF;
END $$;

-- Read both old batch logs and the current source table. Use the latter
-- as the durable source when available, including after upgrading 019.
SELECT to_regclass('species_source_records') IS NOT NULL AS modern \gset
CREATE TEMP TABLE prior_unite ON COMMIT DROP AS
SELECT raw_data->>'externalId' AS taxon_id,species_id
FROM import_rows WHERE raw_data->>'externalSource'='UNITE' AND status='imported';
\if :modern
INSERT INTO prior_unite SELECT external_id,species_id FROM species_source_records WHERE source_name='UNITE';
\endif
ANALYZE prior_unite;

-- Prefer existing IDs, then exact names, then the reviewed spelling pairs,
-- aliases and known name changes. Keep uncertain matches private.
CREATE TEMP TABLE candidates ON COMMIT DROP AS
SELECT i.slug,p.species_id AS id,0 AS priority FROM incoming i JOIN prior_unite p USING(taxon_id)
UNION ALL
SELECT i.slug,s.id,1 FROM incoming i JOIN species s ON lower(trim(s.latin_name))=lower(i.latin)
UNION ALL
SELECT i.slug,s.id,2 FROM incoming i JOIN species s ON lower(s.slug)=i.slug
UNION ALL
SELECT i.slug,a.species_id,3 FROM incoming i JOIN species_aliases a ON lower(trim(a.alias_name))=lower(i.latin)
UNION ALL
SELECT i.slug,s.id,4 FROM incoming i CROSS JOIN LATERAL unnest(i.other_names) n
JOIN species s ON lower(trim(s.latin_name))=lower(n);
ANALYZE candidates;
CREATE TEMP TABLE targets ON COMMIT DROP AS
WITH chosen AS (
  SELECT DISTINCT ON (c.slug) c.slug,c.id,c.priority
  FROM candidates c JOIN species s ON s.id=c.id
  ORDER BY c.slug,c.priority,nullif(trim(s.strain_number),'') IS NOT NULL,s.slug
)
SELECT DISTINCT ON (i.slug) i.slug,i.latin,i.phylum,i.class_name,i.order_name,i.family,i.taxon_id,
       coalesce(c.id,gen_random_uuid()) AS id,gen_random_uuid() AS tx,
       c.id IS NULL AS is_new,c.priority
FROM incoming i LEFT JOIN chosen c USING(slug)
ORDER BY i.slug,octet_length(i.latin),i.taxon_id;
ALTER TABLE targets ADD PRIMARY KEY (slug);
ANALYZE targets;
DO $$
BEGIN
  IF EXISTS (SELECT FROM targets t JOIN species s USING(id) WHERE s.organism_type<>'fungi')
     OR EXISTS (SELECT FROM incoming i JOIN prior_unite p USING(taxon_id)
                JOIN targets t USING(slug) WHERE t.id<>p.species_id) THEN
    RAISE EXCEPTION 'Conflicting existing identity';
  END IF;
END $$;

INSERT INTO taxonomies(id,kingdom,phylum,class_name,order_name,family,genus,species_epithet,full_path,source)
SELECT tx,'Fungi',phylum,class_name,order_name,family,split_part(latin,' ',1),split_part(latin,' ',2),
       concat_ws('; ','Fungi',phylum,class_name,order_name,family,split_part(latin,' ',1),latin),
       'UNITE:'||taxon_id FROM targets WHERE is_new;
INSERT INTO species(id,slug,latin_name,organism_type,taxonomy_id,summary,status)
SELECT id,slug,latin,'fungi',tx,
       concat_ws(' ',latin,'在 UNITE 清单中的分类为',concat_ws(' / ',phylum,class_name,order_name,family,split_part(latin,' ',1)))
       ||'。来源：UNITE Community、Abarenkov K（PlutoF，CC BY 4.0，doi:10.15468/mkpcy3）。','draft'
FROM targets WHERE is_new;
INSERT INTO species_aliases(species_id,alias_name,alias_type,source)
SELECT t.id,i.latin,'synonym','UNITE:'||i.taxon_id FROM targets t JOIN incoming i USING(slug)
WHERE t.is_new AND t.latin<>i.latin;

CREATE TEMP TABLE records ON COMMIT DROP AS
SELECT i.taxon_id,t.id AS species_id,i.slug,i.scientific,i.latin,
       'https://doi.org/10.15156/BIO/'||i.sh[1] AS url,
       i.latin||' 在 UNITE 清单中直接关联 '||cardinality(i.sh)||' 个物种假说。' AS note,
       jsonb_build_object('dataset_doi','10.15468/mkpcy3','unite_taxon_id',i.taxon_id,
         'license','https://creativecommons.org/licenses/by/4.0/',
         'attribution','UNITE Community, Abarenkov K (2024). PlutoF via GBIF',
         'scientific_name',i.scientific,'sh_codes',i.sh,
         'sh_dois',ARRAY(SELECT '10.15156/BIO/'||x FROM unnest(i.sh) x),
         'review_status','pending','scope','species taxonomy','batch','unite-full-20260810') AS payload,
       CASE WHEN t.is_new AND i.taxon_id=t.taxon_id THEN 'new' ELSE 'source' END AS kind
FROM incoming i JOIN targets t USING(slug);
ANALYZE records;
\if :modern
INSERT INTO species_source_records(species_id,source_name,external_id,source_url,
    original_scientific_name,localized_summary,raw_payload,retrieved_at)
SELECT species_id,'UNITE',taxon_id,url,scientific,note,payload,DATE '2026-12-14' FROM records
ON CONFLICT (source_name,external_id) DO NOTHING;
\endif

-- Partition new species separately from additional sources.
CREATE TEMP TABLE pending ON COMMIT DROP AS
SELECT r.*,row_number() OVER (PARTITION BY kind ORDER BY slug,taxon_id)-1 AS pos
FROM records r WHERE NOT EXISTS (SELECT FROM prior_unite p WHERE p.taxon_id=r.taxon_id);
CREATE TEMP TABLE batches ON COMMIT DROP AS
SELECT gen_random_uuid() AS id,kind,pos/100 AS part,count(*) AS total
FROM pending GROUP BY kind,pos/100;
INSERT INTO import_batches(id,entity_type,source_filename,total_rows,success_rows,status,completed_at)
SELECT id,'species_source_records','unite-full-20260810-'||kind||'-'||lpad((part+1)::text,4,'0')||'.tsv',
       total,total,'completed',now() FROM batches;
\if :modern
UPDATE import_batches SET source_type='UNITE' WHERE id IN (SELECT id FROM batches);
\endif
INSERT INTO import_rows(batch_id,row_number,species_id,status,raw_data)
SELECT b.id,p.pos%100+1,p.species_id,'imported',
       jsonb_build_object('slug',s.slug,'latinName',s.latin_name,'organismType','fungi',
         'externalSource','UNITE','externalId',p.taxon_id,'sourceUrl',p.url,
         'originalScientificName',p.scientific,'localizedSummary',p.note,
         'retrievedAt','2026-12-14','rawPayload',p.payload)
FROM pending p JOIN batches b ON p.kind=b.kind AND p.pos/100=b.part
JOIN species s ON s.id=p.species_id;
DO $$
BEGIN
  IF (SELECT count(*) FROM records)<>37455 OR EXISTS (
    SELECT FROM targets t LEFT JOIN species s USING(id)
    WHERE s.id IS NULL OR (t.is_new AND s.status<>'draft')
  ) OR (SELECT count(*) FROM import_rows r JOIN batches b ON b.id=r.batch_id)
       <> (SELECT count(*) FROM pending) THEN
    RAISE EXCEPTION 'UNITE verification failed';
  END IF;
END $$;
SELECT kind,count(*) AS batches,sum(total) AS records FROM batches GROUP BY kind;
SELECT priority,count(*) FROM targets GROUP BY priority ORDER BY priority;
COMMIT;
