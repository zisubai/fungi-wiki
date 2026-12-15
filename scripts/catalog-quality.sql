-- Published catalog coverage. Missing references are a catalog gap only.
BEGIN READ ONLY;
WITH coverage AS (
  SELECT s.id, count(DISTINCT e.literature_id) AS papers
  FROM species s LEFT JOIN evidences e ON e.species_id = s.id
  WHERE s.status = 'published'
  GROUP BY s.id
)
SELECT count(*) AS published,
       count(*) FILTER (WHERE papers > 0) AS with_papers,
       count(*) FILTER (WHERE papers = 0) AS without_papers,
       round(100.0 * count(*) FILTER (WHERE papers > 0) / nullif(count(*), 0), 2) AS coverage_pct
FROM coverage;

WITH cited AS (
  SELECT l.* FROM literatures l WHERE EXISTS (
    SELECT 1 FROM evidences e JOIN species s ON s.id = e.species_id
    WHERE e.literature_id = l.id AND s.status = 'published'
  )
)
SELECT count(*) AS cited_records,
       count(*) FILTER (WHERE nullif(trim(title), '') IS NULL) AS missing_title,
       count(*) FILTER (WHERE publication_year IS NULL) AS missing_year,
       count(*) FILTER (WHERE nullif(trim(doi), '') IS NULL AND nullif(trim(pmid), '') IS NULL
                         AND nullif(trim(source_url), '') IS NULL) AS missing_locator
FROM cited;
COMMIT;
