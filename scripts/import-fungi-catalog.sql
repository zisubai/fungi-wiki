-- Run with psql -X from repository root. Default is a rollback rehearsal.
\set ON_ERROR_STOP on
\if :{?publish}
\else
\set publish 0
\endif
BEGIN;
SET LOCAL lock_timeout='5s';
SELECT pg_advisory_xact_lock(672019031);
CREATE TEMP TABLE incoming (
 slug text PRIMARY KEY, latin text UNIQUE NOT NULL, cn text UNIQUE NOT NULL,
 ncbi bigint UNIQUE NOT NULL, inat bigint UNIQUE NOT NULL,
 phylum text NOT NULL, class_name text NOT NULL, order_name text NOT NULL,
 family text NOT NULL, genus text NOT NULL,
 CHECK (latin ~ '^[A-Z][a-z]+ [a-z-]+$' AND genus=split_part(latin,' ',1)),
 CHECK (slug=replace(lower(latin),' ','-') AND length(cn)>=2 AND ncbi>0 AND inat>0)
) ON COMMIT DROP;
\copy incoming FROM 'docs/catalog/fungi-001.csv' WITH (FORMAT csv, HEADER)
DO $$ BEGIN
 IF (SELECT count(*) FROM incoming)<>1010 THEN RAISE EXCEPTION 'Unexpected manifest size'; END IF;
END $$;
LOCK TABLE species, species_aliases, species_source_records IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE known ON COMMIT DROP AS
 SELECT lower(latin_name) AS name FROM species
 UNION SELECT chinese_name FROM species
 UNION SELECT lower(alias_name) FROM species_aliases
 UNION SELECT lower(original_scientific_name) FROM species_source_records;
CREATE TEMP TABLE ready ON COMMIT DROP AS
SELECT i.*,gen_random_uuid() AS sid,gen_random_uuid() AS tx,
 'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id='||ncbi AS nurl,
 'https://www.inaturalist.org/taxa/'||inat AS iurl
FROM incoming i
WHERE NOT EXISTS (SELECT FROM known WHERE name=lower(i.latin))
  AND NOT EXISTS (SELECT FROM known WHERE name=i.cn)
  AND NOT EXISTS (SELECT FROM species WHERE slug=i.slug);
SELECT count(*) AS additions FROM ready;
INSERT INTO taxonomies(id,kingdom,phylum,class_name,order_name,family,genus,species_epithet,full_path,source)
SELECT tx,'Fungi',phylum,class_name,order_name,family,genus,split_part(latin,' ',2),
 concat_ws('; ','Fungi',phylum,class_name,order_name,family,genus,latin),'NCBI Taxonomy:'||ncbi FROM ready;
INSERT INTO species(id,slug,latin_name,chinese_name,taxonomy_id,organism_type,status,published_at,summary)
SELECT sid,slug,latin,cn,tx,'fungi','published',now(),
 concat_ws(E'\n','基础百科 · '||cn||'（'||latin||'）属于 '||family||' 科的 '||genus||' 属。',
 concat_ws(' / ','Fungi',phylum,class_name,order_name,family,genus)||'。中文名来自 iNaturalist。',nurl,iurl)
FROM ready;
INSERT INTO species_source_records(species_id,source_name,external_id,source_url,
 original_scientific_name,localized_summary,raw_payload,retrieved_at)
SELECT r.sid,v.name,v.external_id,v.url,r.latin,s.summary,
 (to_jsonb(r)-'sid'-'tx')||jsonb_build_object('batch','fungi-001'),now()
FROM ready r JOIN species s ON s.id=r.sid
CROSS JOIN LATERAL (VALUES ('NCBI Taxonomy',r.ncbi::text,r.nurl),('iNaturalist',r.inat::text,r.iurl)) v(name,external_id,url);
\if :publish
COMMIT;
\else
ROLLBACK;
\endif
