-- 从 Naranjo et al. (2015) 补充未培养 Ascomycota 菌株 BM-103 的序列、系统发育和石脑油系统污染监测证据。
-- 本轮只添加 BM-103 这一未完成分类的环境菌株；不把它擅自命名为 Noosia、Sporidesmium 或其他具体属种。
-- BM-103 已失去活性并停止生长，论文没有完成正式分类，也没有直接测量石油烃降解、腐蚀速率或现场控制效果。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', NULL, NULL, NULL, NULL, NULL,
    'Fungi; Ascomycota; uncultured Ascomycota strain BM-103',
    'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014; BM-103 remains unclassified'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; uncultured Ascomycota strain BM-103'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'uncultured-ascomycota-bm103',
    'Ascomycota sp.',
    '未培养子囊菌 BM-103',
    t.id,
    'BM-103',
    'fungi',
    '委内瑞拉奥里诺科重油带石脑油储罐内部；分离株随后失去活性并停止生长',
    '待安全审核',
    FALSE,
    'BM-103 是从委内瑞拉石油设施石脑油储罐内部获得的未培养子囊菌菌株。28S rRNA 序列与 Noosia banksiae 和 Sporidesmium tengii 各约 98% 一致，也与多个未培养真菌/子囊菌克隆显示 96%–97% 的相似性；Neighbor-Joining 系统发育树将 BM-103 置于独立分支，作者据此提出其可能代表新的未培养真菌种系。但 BM-103 已失去活性并停止生长，研究没有完成正式分类。该条目只记录环境序列和污染监测证据，不将其命名为 Noosia、Sporidesmium 或其他具体分类单元。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; uncultured Ascomycota strain BM-103'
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
    ('uncultured Ascomycota fungus BM-103', 'strain-name'),
    ('BM-103', 'strain'),
    ('Ascomycota sp. BM-103', 'unclassified-name'),
    ('未培养子囊菌 BM-103', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'uncultured-ascomycota-bm103'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '未培养 Ascomycota 菌株 BM-103 可作为石脑油储罐环境中的真菌序列监测对象。研究以 28S rRNA 测序获得其与 Noosia banksiae 和 Sporidesmium tengii 各约 98% 的相似性，并通过 Neighbor-Joining 树观察到独立分支；但菌株已失去活性并停止生长，正式分类没有完成。该证据只支持环境污染调查和后续序列研究，不支持把 BM-103 作为已鉴定功能菌、石油烃降解菌或腐蚀控制菌使用。',
       'low',
       '28S rRNA PCR 测序、BLASTN/MycoBank 比对和 Neighbor-Joining 系统发育分析；菌株失活后未完成培养验证',
       '石油设施环境真菌序列监测、未知真菌多样性调查和生物腐蚀风险研究',
       55
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
WHERE s.slug = 'uncultured-ascomycota-bm103'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '仅能确定属于真菌界子囊菌门；论文没有完成 BM-103 的属级或种级分类。项目使用自定义环境序列条目，不把 Noosia banksiae 或 Sporidesmium tengii 作为其名称。',
       '未培养且已失活；论文没有提供可重复的菌落、孢子或菌丝形态描述。',
       'BM-103 已停止生长，无法从本文获得稳定培养条件、生理参数、代谢能力或石脑油降解数据。',
       '从委内瑞拉奥里诺科重油带石脑油储罐内部样品中获得；序列与多个已知和未培养子囊菌序列具有中等相似性，但系统发育树显示其处于独立位置。',
       '适用于石油设施未知真菌序列调查、环境真菌多样性和生物腐蚀风险监测；不适合作为已验证的功能菌条目或工艺菌株。',
       'BM-103 失活、未完成正式分类，且没有菌株级安全和环境风险评价。不得复苏、扩增、投放或用于工艺应用；条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'uncultured-ascomycota-bm103'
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
    '中文编辑摘要：研究从委内瑞拉石油设施的石脑油储罐和输送管线中分离真菌，并通过 28S rRNA 测序和系统发育分析鉴定出 BM-102、BM-103、BM-104 和 BM-105 四个菌株。BM-103 与 Noosia banksiae 和 Sporidesmium tengii 各约 98% 一致，系统发育树显示其处于独立分支；但该菌株失去活性并停止生长，研究没有完成正式分类。该结果为石脑油系统中的未知真菌序列监测和生物腐蚀风险调查提供了初步证据。',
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
       'Naranjo 等（2015）从委内瑞拉奥里诺科重油带石脑油储罐内部样品分离出 BM-103。28S rRNA 序列与 Noosia banksiae 和 Sporidesmium tengii 各约 98% 一致，也与多个未培养真菌或子囊菌克隆显示 96%–97% 相似性。Neighbor-Joining 系统发育树显示 BM-103 位于独立分支；但菌株随后失去活性并停止生长，作者没有完成其分类学确认，只提出其可能代表新的未培养真菌种系。该证据只支持 BM-103 作为未知真菌序列和石油设施污染监测对象，不支持石油烃降解、腐蚀控制或开放环境应用。',
       'medium',
       55
FROM species s
JOIN function_tags ft ON ft.code = 'biocorrosion-monitoring'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.52014')
WHERE s.slug = 'uncultured-ascomycota-bm103'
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
       '石脑油储罐内部未知 Ascomycota 序列 BM-103 的污染监测',
       '石油设施中可能存在无法稳定培养或无法快速分类的真菌序列，传统培养和种名匹配不足以覆盖全部污染多样性。',
       '在石脑油储罐及相关系统采样，使用 Power 培养基分离并对 28S rRNA 序列进行比对和系统发育分析；对失活菌株保留序列级证据和不确定性边界。',
       'BM-103 与 Noosia banksiae、Sporidesmium tengii 各约 98% 一致，系统发育树显示独立分支，但菌株失活且未完成分类。该结果适合用于未知真菌监测和后续序列研究，不是可复用的工艺菌株。',
       'research',
       'Naranjo et al. 2015; DOI: 10.4236/aim.2015.52014'
FROM species s
WHERE s.slug = 'uncultured-ascomycota-bm103'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '石脑油储罐内部未知 Ascomycota 序列 BM-103 的污染监测'
  );

COMMIT;
