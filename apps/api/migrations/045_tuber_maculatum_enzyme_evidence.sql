-- 从 Nadim et al. (2015) 补充 Tuber maculatum（斑点块菌）的定性胞外酶产生证据。
-- 本轮只添加 T. maculatum；同文中的 T. aestivum 仅作为比较对象，不单独写入。
-- 论文采用平板显色/透明圈等定性方法，未报告酶活性定量值，因此不外推为工业产率。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae',
    'Tuber', 'maculatum',
    'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber maculatum',
    'Nadim et al. 2015; DOI: 10.4236/aim.2015.57054; NCBI Taxonomy'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber maculatum'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'tuber-maculatum',
    'Tuber maculatum',
    '斑点块菌',
    t.id,
    NULL,
    'fungi',
    '芬兰拉赫蒂自然森林采集的块菌子实体；由子实体内部组织分离培养菌丝',
    '待安全审核',
    FALSE,
    'Tuber maculatum 是一种块菌科外生菌根真菌。Nadim 等（2015）在麦芽提取物琼脂等固体培养条件下对其菌丝进行定性胞外酶筛选，观察到淀粉酶、木聚糖酶、漆酶、脂肪酶、过氧化物酶、纤维素酶和过氧化氢酶活性；蛋白酶未检出。该结果支持其作为多酶筛选对象，但实验未提供定量酶活、底物质量损失或放大工艺数据。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Pezizomycetes; Pezizales; Tuberaceae; Tuber; Tuber maculatum'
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
       'Tuber maculatum 菌丝在固体指示培养基上显示淀粉酶、木聚糖酶、漆酶、脂肪酶、过氧化物酶、纤维素酶和过氧化氢酶活性；其中脂肪酶显色反应最强（++），其余阳性项目为（+）。蛋白酶未检出。该证据来自定性透明圈、显色或气泡反应，不是标准化定量产率。',
       'high',
       '固体指示培养基筛选；碘显色、Congo red/NaCl 透明圈、1-萘酚氧化显色、过氧化氢/邻苯三酚显色、Tween 20 脂解沉淀和过氧化氢气泡反应',
       '块菌菌丝培养和胞外酶初筛',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
WHERE s.slug = 'tuber-maculatum'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Tuber maculatum 显示纤维素酶、木聚糖酶和漆酶活性，提示其具有木质纤维素相关底物利用潜力；但本研究未测定底物降解率、聚合物质量损失或木质素去除量，因此本条目仅记录为定性生物转化潜力。',
       'medium',
       '羧甲基纤维素和天然木聚糖 Congo red 透明圈，以及 1-萘酚漆酶显色；未进行底物前后质量平衡',
       '木质纤维素相关酶筛选和菌根真菌营养研究',
       72
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
WHERE s.slug = 'tuber-maculatum'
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
WHERE s.slug = 'tuber-maculatum'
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
       '真菌界、子囊菌门、Pezizomycetes、Pezizales、Tuberaceae、Tuber 属；本文处理对象为 Tuber maculatum Vittad.，中文名采用“斑点块菌”。',
       '论文重点为子实体组织分离和菌丝酶活筛选，未给出可用于本项目的独立菌落或子实体形态测量；不据此补写详细形态特征。',
       '菌丝在固体指示培养基上表现出七类胞外酶活性，蛋白酶未检出；脂肪酶反应为 ++，淀粉酶、木聚糖酶、漆酶、过氧化物酶、纤维素酶和过氧化氢酶为 +。',
       '块菌科外生菌根真菌；论文提到与橡树、榛树、山毛榉和桦树等森林树木形成共生关系，并使用芬兰自然森林采集子实体进行分离。',
       '适用于块菌菌丝胞外酶谱初筛、木质纤维素相关酶研究、菌根营养与食用真菌生物技术探索；现有证据尚不足以支持工业化酶生产结论。',
       '论文未给出正式生物安全等级、食品批准或毒理评价；“食用块菌”背景不能替代本物种、菌株和产品级安全审核，应用前需核实鉴定、代谢物和法规状态。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'tuber-maculatum'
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
    ('Tuber maculatum Vittad.', 'authority'),
    ('斑点块菌', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'tuber-maculatum'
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
    '中文编辑摘要：研究在平板固体培养条件下比较 Tuber maculatum 和 Tuber aestivum 菌丝的胞外酶产生。T. maculatum 显示淀粉酶、木聚糖酶、漆酶、脂肪酶、过氧化物酶、纤维素酶和过氧化氢酶七类酶活性，而 T. aestivum 仅显示淀粉酶、过氧化物酶和过氧化氢酶。T. maculatum 的蛋白酶未检出。',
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
       'Nadim 等（2015）从芬兰拉赫蒂自然森林采集的块菌子实体内部组织中分离 Tuber maculatum 菌丝，并在 MEA 和特异性酶指示平板上进行定性筛选。T. maculatum 对淀粉酶、木聚糖酶、漆酶、脂肪酶、过氧化物酶、纤维素酶和过氧化氢酶均呈阳性，其中脂肪酶反应为 ++；蛋白酶为阴性。检测依据包括淀粉碘显色、Congo red 透明圈、1-萘酚氧化显色、邻苯三酚/过氧化氢显色、脂肪酸钙盐沉淀和过氧化氢气泡。该结果支持 T. maculatum 具有多酶胞外分泌潜力，但由于研究为定性平板筛选，不能直接推导酶产率或工业稳定性。',
       'high',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.57054')
WHERE s.slug = 'tuber-maculatum'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Tuber maculatum 的纤维素酶、木聚糖酶和漆酶检测均为阳性，论文据此讨论其木质纤维素相关酶和潜在腐生营养能力；但研究没有测定底物质量损失、木质素去除率或实际生物转化产率。因此本证据只支持定性生物转化潜力，不支持将该菌描述为已验证的高效降解菌。',
       'medium',
       72
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.57054')
WHERE s.slug = 'tuber-maculatum'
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
       'Tuber maculatum 菌丝胞外酶定性筛选',
       '块菌菌丝具有潜在的胞外酶资源，但不同物种的酶谱和培养响应需要实验区分。',
       '从子实体内部组织分离菌丝，在 MEA 和含特异性底物的指示平板上进行 3–4 d 定性筛选，并用透明圈、显色、沉淀或气泡记录反应。',
       'T. maculatum 显示七类胞外酶活性，脂肪酶反应最强；蛋白酶未检出。该结果适合作为后续定量酶学、底物优化和分子鉴定的起点，尚未达到工业工艺验证阶段。',
       'research',
       'Nadim et al. 2015; DOI: 10.4236/aim.2015.57054'
FROM species s
WHERE s.slug = 'tuber-maculatum'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Tuber maculatum 菌丝胞外酶定性筛选'
  );

COMMIT;
