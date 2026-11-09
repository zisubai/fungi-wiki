-- 从 Nadim et al. (2015) 补充 Tuber aestivum（夏块菌）的定性胞外酶产生证据。
-- 本轮只添加 T. aestivum；同文中的 T. maculatum 已在 045 号迁移中记录。
-- 论文采用平板显色/气泡等定性方法，未报告酶活性定量值，因此不外推为工业产率。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae',
    'Tuber', 'aestivum',
    'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber aestivum',
    'Nadim et al. 2015; DOI: 10.4236/aim.2015.57054; NCBI Taxonomy'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber aestivum'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'tuber-aestivum',
    'Tuber aestivum',
    '夏块菌',
    t.id,
    NULL,
    'fungi',
    '芬兰拉赫蒂自然森林采集的块菌子实体；由子实体内部组织分离培养菌丝',
    '待安全审核',
    FALSE,
    'Tuber aestivum 是一种块菌科外生菌根真菌。Nadim 等（2015）在麦芽提取物琼脂等固体培养条件下对其菌丝进行定性胞外酶筛选，观察到淀粉酶、过氧化物酶和过氧化氢酶活性，其中淀粉酶和过氧化氢酶反应较强；蛋白酶、木聚糖酶、漆酶、脂肪酶和纤维素酶未检出。该结果支持其作为块菌酶谱比较对象，但实验未提供定量酶活、底物质量损失或放大工艺数据。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber aestivum'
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

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Tuber aestivum 菌丝在固体指示培养基上显示淀粉酶、过氧化物酶和过氧化氢酶活性；其中淀粉酶和过氧化氢酶反应较强（++），过氧化物酶为（+）。蛋白酶、木聚糖酶、漆酶、脂肪酶和纤维素酶未检出。该证据来自定性显色或气泡反应，不是标准化定量产率。',
       'high',
       '固体指示培养基筛选；淀粉-碘显色、过氧化氢/邻苯三酚显色和过氧化氢气泡反应',
       '块菌菌丝培养和胞外酶初筛',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
WHERE s.slug = 'tuber-aestivum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id,
       '麦芽提取物琼脂（MEA）及针对性酶指示固体培养基',
       NULL, NULL,
       '未量化；平板固体培养',
       '酶筛选接种后 3–4 d；菌丝保藏于 4℃',
       '块菌子实体表面用 70% 乙醇处理，从内部切取 1–2 mm 组织接种 MEA；黑暗、室温培养并每周显微检查生长与纯度。酶筛选使用约 5 mm 菌丝块，置于含特异性底物的平板中央。论文未将室温换算为具体温度，故数据库温度字段留空。'
FROM species s
WHERE s.slug = 'tuber-aestivum'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '麦芽提取物琼脂（MEA）及针对性酶指示固体培养基'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Pezizomycetes、Pezizales、Tuberaceae、Tuber 属；本文处理对象为 Tuber aestivum Vittad.，中文名采用“夏块菌”。',
       '论文重点为子实体组织分离和菌丝酶活筛选，未给出可用于本项目的独立菌落或子实体形态测量；不据此补写详细形态特征。',
       '菌丝在固体指示培养基上显示淀粉酶、过氧化物酶和过氧化氢酶活性；淀粉酶和过氧化氢酶反应为 ++，过氧化物酶为 +，其余所测酶为阴性。',
       '块菌科外生菌根真菌；论文提到块菌与橡树、榛树、山毛榉和桦树等森林树木形成共生关系，并使用芬兰自然森林采集子实体进行分离。',
       '适用于块菌菌丝胞外酶谱比较、菌根营养研究和食用真菌生物技术探索；现有证据尚不足以支持工业化酶生产结论。',
       '论文未给出正式生物安全等级、食品批准或毒理评价；“食用块菌”背景不能替代本物种、菌株和产品级安全审核，应用前需核实鉴定、代谢物和法规状态。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'tuber-aestivum'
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

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Nadim et al. 2015; DOI: 10.4236/aim.2015.57054'
FROM species s
CROSS JOIN (VALUES
    ('Tuber aestivum Vittad.', 'authority'),
    ('Tuber aestivum/uncinatum', 'literature-name'),
    ('夏块菌', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'tuber-aestivum'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Extracellular Enzymatic Activity of Tuber maculatum and Tuber aestivum Mycelia',
    'Matab Nadim; Shweta Deshaware; Neila Saidi; Mohamed A. Abd-Elhakeem; Heikki Ojamo; Salem Shamekh',
    'Advances in Microbiology',
    2015,
    '10.4236/aim.2015.57054',
    'https://www.scirp.org/journal/paperinformation?paperid=57817',
    '中文编辑摘要：研究在平板固体培养条件下比较 Tuber maculatum 和 Tuber aestivum 菌丝的胞外酶产生。T. aestivum 显示淀粉酶、过氧化物酶和过氧化氢酶三类酶活性，其中淀粉酶和过氧化氢酶反应较强；蛋白酶、木聚糖酶、漆酶、脂肪酶和纤维素酶未检出。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2015.57054')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Nadim 等（2015）从芬兰拉赫蒂自然森林采集的块菌子实体内部组织中分离 Tuber aestivum 菌丝，并在 MEA 和特异性酶指示平板上进行定性筛选。T. aestivum 对淀粉酶、过氧化物酶和过氧化氢酶呈阳性，其中淀粉酶和过氧化氢酶反应为 ++；蛋白酶、木聚糖酶、漆酶、脂肪酶和纤维素酶为阴性。该结果支持 T. aestivum 在特定平板条件下具有有限的胞外酶谱，但由于研究为定性筛选，不能直接推导酶产率或工业稳定性。',
       'high',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.57054')
WHERE s.slug = 'tuber-aestivum'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '工业生物技术与菌根真菌研究',
       'Tuber aestivum 菌丝胞外酶谱定性筛选',
       '块菌物种之间的胞外酶谱差异需要在相同培养条件下进行比较。',
       '从子实体内部组织分离菌丝，在 MEA 和含特异性底物的指示平板上进行 3–4 d 定性筛选，并用显色或气泡记录酶反应。',
       'T. aestivum 显示淀粉酶、过氧化物酶和过氧化氢酶活性，其中淀粉酶和过氧化氢酶反应较强；其余所测酶未检出。该结果适合作为后续定量酶学、底物优化和分子鉴定的起点，尚未达到工业工艺验证阶段。',
       'research',
       'Nadim et al. 2015; DOI: 10.4236/aim.2015.57054'
FROM species s
WHERE s.slug = 'tuber-aestivum'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Tuber aestivum 菌丝胞外酶谱定性筛选'
  );

COMMIT;
