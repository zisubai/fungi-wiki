CREATE TABLE design_projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    target_type VARCHAR(40) NOT NULL,
    target_value VARCHAR(255) NOT NULL,
    objective TEXT,
    chassis_species_id UUID REFERENCES species(id) ON DELETE SET NULL,
    status VARCHAR(40) NOT NULL DEFAULT 'draft',
    risk_level VARCHAR(40) NOT NULL DEFAULT 'unassessed',
    risk_summary TEXT,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT design_projects_target_type_check CHECK (target_type IN ('function', 'product')),
    CONSTRAINT design_projects_status_check CHECK (status IN ('draft', 'in_review', 'approved', 'archived')),
    CONSTRAINT design_projects_risk_level_check CHECK (risk_level IN ('unassessed', 'low', 'medium', 'high', 'blocked'))
);

CREATE INDEX idx_design_projects_owner_updated ON design_projects(owner_id, updated_at DESC);
CREATE INDEX idx_design_projects_chassis ON design_projects(chassis_species_id) WHERE chassis_species_id IS NOT NULL;
