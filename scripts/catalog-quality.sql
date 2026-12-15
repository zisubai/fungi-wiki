-- Published catalog coverage. Missing references are a catalog gap only.
BEGIN READ ONLY;
WITH coverage AS (
  SELECT s.id, count(DISTINCT l.id) FILTER (WHERE NOT l.is_taxonomy) AS papers,
         count(DISTINCT l.id) FILTER (WHERE l.is_taxonomy) AS taxonomy
  FROM species s LEFT JOIN evidences e ON e.species_id = s.id
  LEFT JOIN catalog_sources l ON l.id = e.literature_id
  WHERE s.status = 'published'
  GROUP BY s.id
)
SELECT count(*) AS published,
       count(*) FILTER (WHERE papers > 0) AS with_papers,
       count(*) FILTER (WHERE papers = 0 AND taxonomy > 0) AS taxonomy_only,
       count(*) FILTER (WHERE papers = 0 AND taxonomy = 0) AS no_sources,
       round(100.0 * count(*) FILTER (WHERE papers > 0) / nullif(count(*), 0), 2) AS coverage_pct
FROM coverage;

WITH cited AS (
  SELECT l.* FROM catalog_sources l WHERE EXISTS (
    SELECT 1 FROM evidences e JOIN species s ON s.id = e.species_id
    WHERE e.literature_id = l.id AND s.status = 'published'
  )
)
SELECT count(*) FILTER (WHERE is_taxonomy) AS taxonomy_records,
       count(*) FILTER (WHERE NOT is_taxonomy) AS literature_records,
       count(*) FILTER (WHERE nullif(trim(title), '') IS NULL) AS missing_title,
       count(*) FILTER (WHERE NOT is_taxonomy AND publication_year IS NULL) AS missing_year,
       count(*) FILTER (WHERE nullif(trim(doi), '') IS NULL AND nullif(trim(pmid), '') IS NULL
                         AND nullif(trim(source_url), '') IS NULL) AS missing_locator
FROM cited;
COMMIT;
