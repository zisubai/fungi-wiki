-- Run with psql -XqAt -v ON_ERROR_STOP=1. Only public metadata.
BEGIN READ ONLY;
SELECT json_build_object(
  'slug', s.slug, 'status', s.status, 'latin', s.latin_name, 'zh', s.chinese_name,
  'taxonomy', CASE WHEN s.summary LIKE '基础百科 · %' THEN s.summary ELSE p.taxonomy_summary END,
  'aliases', (SELECT json_agg(DISTINCT alias_name ORDER BY alias_name)
              FROM species_aliases WHERE species_id=s.id),
  'papers', (SELECT json_agg(json_build_object('id',e.id,'title',l.title,
                 'doi',l.doi,'pmid',l.pmid,'journal',l.journal,'year',l.publication_year) ORDER BY e.id)
             FROM evidences e JOIN literatures l ON e.literature_id=l.id WHERE e.species_id=s.id)
) FROM species s LEFT JOIN species_profiles p ON p.species_id=s.id
WHERE s.status='published' ORDER BY s.slug;
COMMIT;
