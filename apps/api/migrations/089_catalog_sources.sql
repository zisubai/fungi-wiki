-- Keep original records intact. Recognise only NCBI taxonomy, not all NCBI links.
CREATE VIEW catalog_sources AS
SELECT l.*,
       (lower(btrim(coalesce(journal, ''))) = 'ncbi taxonomy'
        OR btrim(coalesce(source_url, '')) ~* '^https?://(www[.])?ncbi[.]nlm[.]nih[.]gov/taxonomy(/|[?#]|$)') AS is_taxonomy
FROM literatures l;
