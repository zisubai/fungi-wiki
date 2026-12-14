-- Reading bookmarks are private references, not verified scientific relationships.
CREATE TABLE project_reading (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id uuid NOT NULL REFERENCES design_projects(id) ON DELETE CASCADE,
    species_id uuid REFERENCES species(id) ON DELETE CASCADE,
    evidence_id uuid REFERENCES evidences(id) ON DELETE CASCADE,
    pathway_id uuid REFERENCES pathways(id) ON DELETE CASCADE,
    note text NOT NULL DEFAULT '' CHECK (char_length(note) <= 4000),
    created_at timestamptz NOT NULL DEFAULT now(),
    CHECK (num_nonnulls(species_id, evidence_id, pathway_id) = 1),
    UNIQUE (project_id, species_id),
    UNIQUE (project_id, evidence_id),
    UNIQUE (project_id, pathway_id)
);

CREATE VIEW public_reading_sources AS
    SELECT 'species'::text AS kind, id AS target_id,
           concat_ws(' · ', nullif(chinese_name,''), latin_name) AS title, slug AS locator
    FROM species WHERE status='published'
    UNION ALL
    SELECT 'evidence', e.id, l.title, s.slug
    FROM evidences e JOIN literatures l ON l.id=e.literature_id
    JOIN species s ON s.id=e.species_id WHERE s.status='published'
    UNION ALL
    SELECT 'pathway', id, name, name FROM pathways WHERE status='published';
