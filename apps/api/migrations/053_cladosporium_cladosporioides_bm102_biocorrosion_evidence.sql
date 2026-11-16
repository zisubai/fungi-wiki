-- 从 Naranjo et al. (2015) 补充 Cladosporium cladosporioides BM-102 在石脑油系统中的分离、鉴定和污染监测证据。
-- 本轮只添加 C. cladosporioides BM-102；同文中的 BM-103、BM-104 和 BM-105 不作为本轮新增条目。
-- 论文支持的是石脑油系统污染关联和分子鉴定，不等同于已验证的石油烃降解、腐蚀速率或现场控制效果。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Dothideomycetes', 'Cladosporiales',
    'Cladosporiaceae', 'Cladosporium', 'cladosporioides',
    'Fungi; Ascomycota; Dothideomycetes; Cladosporiales; Cladosporiaceae; Cladosporium; Cladosporium cladosporioides',
    'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014; NCBI Taxonomy 29917'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Cladosporiales; Cladosporiaceae; Cladosporium; Cladosporium cladosporioides'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'cladosporium-cladosporioides-bm102',
    'Cladosporium cladosporioides',
    '枝孢霉 BM-102',
    t.id,
    'BM-102',
    'fungi',
    '委内瑞拉奥里诺科重油带 MC 集群油井样品；分离自石脑油相关石油设施系统',
    '待安全审核',
    FALSE,
    'Cladosporium cladosporioides BM-102 是从委内瑞拉石油设施石脑油系统相关 MC 集群油井样品中分离的丝状真菌。研究通过 28S rRNA 测序显示 BM-102 与 C. cladosporioides 100% 一致，GenBank 登录号为 KF611802.1；Neighbor-Joining 系统发育树将其与多个 C. cladosporioides 序列聚类。该条目用于记录燃料/石油设施真菌污染和生物腐蚀风险监测证据；本文没有直接测量 BM-102 的石油烃降解率、腐蚀速率、生物膜量或现场控制效果。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Cladosporiales; Cladosporiaceae; Cladosporium; Cladosporium cladosporioides'
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name),
    taxonomy_id = EXCLUDED.taxonomy_id,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014'
FROM species s
CROSS JOIN (VALUES
    ('Cladosporium cladosporioides BM-102', 'strain-name'),
    ('BM-102', 'strain'),
    ('Cladosporium cladosporioides', 'scientific-name'),
    ('枝孢霉 BM-102', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Cladosporium cladosporioides BM-102 可作为石脑油及石油设施真菌污染的监测对象。研究以 28S rRNA 测序获得 BM-102 与 C. cladosporioides 100% 的序列一致性，并通过 Neighbor-Joining 系统发育树确认其与同种序列聚类。论文讨论真菌代谢物、生物膜和有机酸对燃料系统生物腐蚀/劣化的潜在影响，但没有直接测量 BM-102 的腐蚀速率、石脑油降解率或现场控制效果。',
       'medium',
       'Power 培养基分离、28S rRNA PCR 测序、BLASTN/MycoBank 比对和 Neighbor-Joining 系统发育分析',
       '石油设施储罐、管线和集群油井的真菌污染监测与生物腐蚀风险调查',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    ph_min, ph_max, oxygen_requirement, culture_time, notes
)
SELECT s.id,
       'Power medium（含四环素、氯霉素、卡那霉素、链霉素和氨苄青霉素）',
       NULL, NULL,
       NULL, NULL,
       '论文将采样系统中的相关真菌描述为主要存在于有氧环境；本文未给出 BM-102 的专一培养温度和 pH',
       '样品在选择性 Power 培养基上进行无菌培养分离；论文未为 BM-102 单独报告培养时长',
       'BM-102 来自 MC 集群油井样品；菌株使用 28S rRNA 测序进行鉴定。'
FROM species s
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'Power medium（含四环素、氯霉素、卡那霉素、链霉素和氨苄青霉素）'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '按 NCBI Taxonomy 29917 记录为 Fungi、Ascomycota、Dothideomycetes、Cladosporiales、Cladosporiaceae、Cladosporium、C. cladosporioides。',
       '本文确认 BM-102 为丝状真菌，但没有报告 BM-102 的专一菌落、孢子或菌丝形态；项目不把同文对酵母 BM-104 的形态描述转移到 BM-102。',
       'BM-102 的 28S rRNA 序列与 C. cladosporioides 100% 一致；本文未提供该菌株的完整生理谱、石脑油最低生长条件或腐蚀速率。',
       '从委内瑞拉奥里诺科重油带 MC 集群油井样品分离；研究将其置于石脑油储罐/输送管线相关真菌污染和燃料系统生物腐蚀背景下讨论。',
       '适用于石油设施真菌污染调查、分子监测、储罐/管线生物腐蚀风险评估和后续燃料耐受研究；现有证据不足以支持直接用于腐蚀控制或石油烃生物修复。',
       '本文未提供 BM-102 的致病性、毒力、抗性、环境释放或工业投加评价；使用前需进行菌株级安全审核，条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
ON CONFLICT (species_id) DO UPDATE SET
    taxonomy_summary = EXCLUDED.taxonomy_summary,
    morphology = EXCLUDED.morphology,
    physiology = EXCLUDED.physiology,
    ecology = EXCLUDED.ecology,
    research_value = EXCLUDED.research_value,
    safety_notes = EXCLUDED.safety_notes,
    genome_url = EXCLUDED.genome_url,
    curated_level = EXCLUDED.curated_level,
    updated_at = NOW();

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'First Evidence of Fungal Strains Isolated and Identified from Naphtha Storage Tanks and Transporting Pipelines in Venezuelan Oil Facilities',
    'Leopoldo Naranjo; Beatriz Pernía; Ysvic Inojosa; Diego Rojas; Lucia Sena D’Anna; Meralys González; Ángela De Sisto',
    'Advances in Microbiology',
    2015,
    '10.4236/aim.2015.52014',
    'https://www.scirp.org/journal/paperinformation?paperid=53999',
    '中文编辑摘要：研究从委内瑞拉石油设施的石脑油储罐和输送管线中分离真菌，并通过 28S rRNA 测序和系统发育分析鉴定出 BM-102、BM-103、BM-104 和 BM-105 四个菌株。其中 BM-102 与 Cladosporium cladosporioides 的序列一致性为 100%，GenBank 登录号 KF611802.1，并在系统发育树中与同种序列聚类。研究为石脑油系统中的真菌污染、生物腐蚀和燃料劣化监测提供了初步菌株证据。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2015.52014')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Naranjo 等（2015）从委内瑞拉奥里诺科重油带石脑油系统相关采样点分离四个真菌菌株。BM-102 来自 MC 集群油井样品，28S rRNA 测序显示其与 Cladosporium cladosporioides 100% 一致，GenBank 登录号为 KF611802.1。Neighbor-Joining 系统发育树将 BM-102 与多个 C. cladosporioides 序列聚类。该证据支持 BM-102 作为石油设施真菌污染与生物腐蚀风险监测对象；论文没有直接证明 BM-102 的石油烃降解率、腐蚀速率、生物膜量或现场控制效果。',
       'high',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.52014')
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '石油设施运维与环境微生物监测',
       'MC 集群油井及石脑油相关系统中的 C. cladosporioides BM-102 污染监测',
       '石油设施中的丝状真菌可能与生物膜、代谢酸和燃料生物劣化相关，需要进行菌株识别和空间分布监测。',
       '在石脑油储罐、输送管线、集群油井和对照水样点采样，使用选择性 Power 培养基分离真菌，再以 28S rRNA 测序、系统发育分析和菌株保藏记录进行鉴定。',
       'BM-102 从 MC 集群油井样品中分离，28S rRNA 与 C. cladosporioides 100% 一致，并在系统发育树中与同种序列聚类。该结果适合用于风险监测和后续验证，不是已经完成的腐蚀控制或石油烃降解方案。',
       'research',
       'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014'
FROM species s
WHERE s.slug = 'cladosporium-cladosporioides-bm102'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'MC 集群油井及石脑油相关系统中的 C. cladosporioides BM-102 污染监测'
  );

COMMIT;
