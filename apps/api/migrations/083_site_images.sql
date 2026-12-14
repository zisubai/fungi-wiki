-- Older versions keep their inline images. New versions share immutable assets.
CREATE TABLE site_images (
    digest BYTEA PRIMARY KEY,
    data_url TEXT NOT NULL
);
ALTER TABLE site_versions
    ADD COLUMN logo_digest BYTEA REFERENCES site_images(digest),
    ADD COLUMN art_digest BYTEA REFERENCES site_images(digest);

CREATE FUNCTION site_image_ref(image_url TEXT) RETURNS BYTEA LANGUAGE plpgsql AS $$
DECLARE
    key_hash BYTEA;
BEGIN
    IF NULLIF(image_url, '') IS NULL THEN
        RETURN NULL;
    END IF;
    key_hash := sha256(convert_to(image_url, 'UTF8'));
    INSERT INTO site_images (digest, data_url) VALUES (key_hash, image_url)
        ON CONFLICT (digest) DO NOTHING;
    RETURN key_hash;
END;
$$;

-- Resolve only visible recommendations, in editorial order, without rewriting history.
CREATE VIEW site_version_content AS
SELECT v.id, v.published,
       v.content || jsonb_build_object(
           'logo', COALESCE(logo.data_url, v.content->>'logo', ''),
           'art', COALESCE(art.data_url, v.content->>'art', ''),
           'featured', ARRAY(
               SELECT f.slug
               FROM jsonb_array_elements_text(v.content->'featured') WITH ORDINALITY AS f(slug, pos)
               JOIN species s ON s.slug = f.slug AND s.status = 'published'
               ORDER BY f.pos
           )
       ) AS content
FROM site_versions v
LEFT JOIN site_images logo ON logo.digest = v.logo_digest
LEFT JOIN site_images art ON art.digest = v.art_digest;
