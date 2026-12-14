-- Required before the historical imports, including on a fresh installation.
ALTER TABLE species_profiles
    DROP CONSTRAINT IF EXISTS species_profiles_level_check,
    ADD CONSTRAINT species_profiles_level_check CHECK (
        curated_level IN ('standard', 'featured', 'expert_reviewed', 'paper-derived-draft')
    );
ALTER TABLE taxonomies ALTER COLUMN source TYPE TEXT;
ALTER TABLE species_aliases ALTER COLUMN source TYPE TEXT;
