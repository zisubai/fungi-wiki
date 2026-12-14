CREATE TABLE site_versions (
  id BIGSERIAL PRIMARY KEY,
  published BOOLEAN NOT NULL,
  content JSONB NOT NULL,
  author UUID REFERENCES users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX site_versions_live ON site_versions(id DESC) WHERE published;
