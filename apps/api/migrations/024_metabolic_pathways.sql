CREATE TABLE pathways (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(120) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(120),
    description TEXT,
    input_compounds TEXT[] NOT NULL DEFAULT '{}',
    output_compounds TEXT[] NOT NULL DEFAULT '{}',
    external_database VARCHAR(80),
    external_id VARCHAR(160),
    source_url TEXT,
    evidence_summary TEXT,
    status VARCHAR(40) NOT NULL DEFAULT 'draft',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT pathways_status_check CHECK (status IN ('draft', 'published', 'archived'))
);

CREATE TABLE design_project_pathways (
    project_id UUID NOT NULL REFERENCES design_projects(id) ON DELETE CASCADE,
    pathway_id UUID NOT NULL REFERENCES pathways(id) ON DELETE RESTRICT,
    pathway_role VARCHAR(40) NOT NULL DEFAULT 'candidate',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY(project_id, pathway_id),
    CONSTRAINT design_project_pathway_role_check CHECK (pathway_role IN ('primary', 'supporting', 'candidate'))
);

CREATE INDEX idx_pathways_status_category ON pathways(status, category, name);
CREATE INDEX idx_design_project_pathways_pathway ON design_project_pathways(pathway_id);

INSERT INTO pathways(code,name,category,description,input_compounds,output_compounds,external_database,external_id,source_url,evidence_summary,status) VALUES
('glycolysis','糖酵解途径','中心碳代谢','将葡萄糖逐步转化为丙酮酸并产生能量与还原力。',ARRAY['D-葡萄糖'],ARRAY['丙酮酸','ATP','NADH'],'KEGG','map00010','https://www.kegg.jp/pathway/map00010','基础通路条目，具体宿主中的反应完整性需结合基因组证据确认。','published'),
('citrate-cycle','柠檬酸循环','中心碳代谢','氧化乙酰辅酶 A，并为能量代谢和生物合成提供中间体。',ARRAY['乙酰辅酶A'],ARRAY['二氧化碳','NADH','FADH2'],'KEGG','map00020','https://www.kegg.jp/pathway/map00020','基础通路条目，具体活性需结合培养条件和实验数据确认。','published'),
('lactate-fermentation','乳酸发酵','发酵代谢','以丙酮酸为直接前体生成乳酸并再生 NAD+。',ARRAY['丙酮酸','NADH'],ARRAY['乳酸','NAD+'],'MetaCyc','ANAEROFRUCAT-PWY','','用于项目检索的人工整理条目，不包含实验操作参数。','published')
ON CONFLICT(code) DO NOTHING;
