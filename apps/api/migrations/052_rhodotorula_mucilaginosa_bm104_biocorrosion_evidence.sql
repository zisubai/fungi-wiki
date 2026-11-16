-- 从 Naranjo et al. (2015) 补充 Rhodotorula mucilaginosa BM-104 在石脑油储罐/管线中的分离、鉴定和生物腐蚀监测证据。
-- 本轮只添加 R. mucilaginosa BM-104；同文中的 BM-102、BM-103 和 BM-105 不作为本轮新增条目。
-- 论文证明的是污染关联、分子鉴定和菌株分布，不等同于已经完成石油烃降解、腐蚀速率或现场生物防治验证。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '生物腐蚀监测',
    'biocorrosion-monitoring',
    '用于识别、追踪或评估燃料系统、储罐和管线中的真菌污染及其潜在生物腐蚀风险；不等同于已验证的腐蚀控制效果。',
    85
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales',
    'Sporidiobolaceae', 'Rhodotorula', 'mucilaginosa',
    'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula mucilaginosa',
    'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014; NCBI Taxonomy 5537'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula mucilaginosa'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'rhodotorula-mucilaginosa-bm104',
    'Rhodotorula mucilaginosa',
    '胶红酵母 BM-104',
    t.id,
    'BM-104',
    'fungi',
    '委内瑞拉奥里诺科重油带石脑油系统；从高损伤 T2 B 石脑油管线分支和石脑油入口处样品中分离',
    '待安全审核',
    FALSE,
    'Rhodotorula mucilaginosa BM-104 是从委内瑞拉石油设施石脑油系统分离的酵母。研究用 28S rRNA 测序将 BM-104 鉴定为与 R. mucilaginosa 98% 一致，并用 ERIC-PCR 指纹支持高损伤管线分支与入口处分离株为同一菌株。菌落呈橙色、粉红色至珊瑚色，表面可由光滑到具皱褶、暗淡到有光泽；文中报告细胞为直径约 2–5 μm 的球形酵母。该条目用于记录石脑油设施中的真菌污染、生物腐蚀风险监测和后续菌株耐受/降解研究，不把本文结果扩写成已证实的石油烃降解或腐蚀控制效果。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula mucilaginosa'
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
    ('Rhodotorula mucilaginosa BM-104', 'strain-name'),
    ('BM-104', 'strain'),
    ('Rhodotorula mucilaginosa', 'scientific-name'),
    ('胶红酵母 BM-104', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Rhodotorula mucilaginosa BM-104 可作为石脑油储罐和管线真菌污染的监测对象。研究以 28S rRNA 测序获得与 R. mucilaginosa 98% 的序列一致性，并以 ERIC-PCR 指纹支持两个采样点的分离株属于同一菌株。论文讨论了真菌产生有机酸、过氧化物和生物膜对燃料系统生物腐蚀/劣化的潜在影响，但没有直接测量 BM-104 的腐蚀速率、石脑油降解率或现场控制效果。',
       'medium',
       'Power 培养基分离、28S rRNA PCR 测序、BLASTN/MycoBank 比对、Neighbor-Joining 系统发育分析和 ERIC-PCR 指纹',
       '石脑油储罐与输送管线的微生物污染监测、生物腐蚀风险调查',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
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
       '论文将采样系统中的相关真菌描述为主要存在于有氧环境；本文未给出 BM-104 的专一培养温度和 pH',
       '样品在选择性 Power 培养基上进行无菌培养分离；论文未为 BM-104 单独报告培养时长',
       '采样来自石脑油储罐、管线分支、集群油井及入口处；BM-104 由 28S rRNA 测序鉴定，培养条件和抗生素浓度按论文记录。'
FROM species s
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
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
       '按 NCBI Taxonomy 5537 记录为 Fungi、Basidiomycota、Pucciniomycotina、Microbotryomycetes、Sporidiobolales、Sporidiobolaceae、Rhodotorula、R. mucilaginosa。',
       '论文报告 BM-104 为酵母；菌落橙色至粉红/珊瑚色，表面可由光滑到具皱褶、暗淡到有光泽；显微观察显示球形细胞，直径约 2–5 μm。',
       'BM-104 的 28S rRNA 序列与 R. mucilaginosa 98% 一致；研究还用 ERIC-PCR 比较入口处和 T2 B 管线分支的分离株。本文未给出该菌株的完整生理谱、石脑油最低生长条件或腐蚀速率。',
       '从委内瑞拉奥里诺科重油带石脑油储罐/输送管线系统分离；样品伴随水、沉积物、轻质原油或高盐生产水等环境因素。论文将其与石脑油系统的生物污染和潜在生物腐蚀风险联系起来。',
       '适用于燃料系统真菌污染调查、分子监测、储罐/管线生物腐蚀风险评估和后续石油烃耐受研究；现有证据不足以支持直接用于腐蚀控制或生物降解工艺。',
       'Rhodotorula 属的环境分离株需要进行菌株级生物安全和机会致病风险审核。本文未提供 BM-104 的致病性、毒力、抗性、环境释放或工业投加评价；条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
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
    '中文编辑摘要：研究从委内瑞拉石油设施的石脑油储罐和输送管线中分离真菌，并通过 28S rRNA 测序和系统发育分析鉴定出 BM-102、BM-103、BM-104 和 BM-105 四个菌株。其中 BM-104 与 Rhodotorula mucilaginosa 的序列一致性为 98%，ERIC-PCR 指纹支持其在高损伤 T2 B 管线分支和石脑油入口处的分离株属于同一菌株。研究为石脑油系统中的真菌污染、生物腐蚀和燃料劣化监测提供了初步菌株证据。',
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
       'Naranjo 等（2015）从委内瑞拉奥里诺科重油带石脑油系统分离四个真菌菌株。BM-104 来自高损伤 T2 B 石脑油管线分支，28S rRNA 测序显示其与 Rhodotorula mucilaginosa 98% 一致；GenBank 登录号为 KF611803.1。Neighbor-Joining 系统发育树中 BM-104 与多条 R. mucilaginosa 序列聚类。ERIC-PCR 指纹进一步表明，石脑油入口处和 T2 B 管线分支的 R. mucilaginosa 分离株为同一菌株。论文报告其菌落呈橙色至粉红/珊瑚色，细胞为直径约 2–5 μm 的球形酵母。该证据支持 BM-104 作为石脑油储罐/管线真菌污染与生物腐蚀风险监测对象；论文没有直接证明 BM-104 的石油烃降解率、腐蚀速率或现场控制效果。',
       'high',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.52014')
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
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
       '石脑油储罐和输送管线中的 R. mucilaginosa BM-104 污染监测',
       '石脑油系统中的真菌可能形成生物膜并产生有机酸、过氧化物等代谢物，增加燃料劣化和真菌影响腐蚀的监测难度。',
       '在石脑油储罐、管线分支、油井和入口处采样，使用选择性 Power 培养基分离真菌，以 28S rRNA 测序和系统发育分析鉴定，并用 ERIC-PCR 比较不同采样点的菌株指纹。',
       'BM-104 在高损伤 T2 B 管线分支和石脑油入口处被检出，序列与 R. mucilaginosa 98% 一致，ERIC-PCR 支持两个采样点的分离株为同一菌株。该结果适合用于风险监测和后续验证，不是已经完成的腐蚀控制方案。',
       'research',
       'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014'
FROM species s
WHERE s.slug = 'rhodotorula-mucilaginosa-bm104'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '石脑油储罐和输送管线中的 R. mucilaginosa BM-104 污染监测'
  );

COMMIT;
