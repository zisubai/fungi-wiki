-- 从 Urano et al. (2019) 补充 S4 菌株的发酵、宽 pH 生长和培养基 pH 提升证据。
-- 论文写作 Candida intermedia；NCBI accession LC438641 当前记录为 Sungouiella intermedia，
-- 因此主条目采用 NCBI 当前名称，并保留论文名称作为别名。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    'pH 中和',
    'ph-neutralization',
    '用于记录菌株培养过程中使酸性培养基 pH 升高的表型；不等同于污染物降解、现场修复或开放环境应用许可。',
    86
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Pichiomycetes', NULL,
    'Metschnikowiaceae', 'Sungouiella', 'intermedia',
    'Fungi; Ascomycota; Saccharomycotina; Pichiomycetes; Metschnikowiaceae; Sungouiella; Sungouiella intermedia',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 45354; accession LC438641'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Saccharomycotina; Pichiomycetes; Metschnikowiaceae; Sungouiella; Sungouiella intermedia'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'sungouiella-intermedia-s4',
    'Sungouiella intermedia',
    'S4 宽 pH 发酵酵母',
    t.id,
    'S4',
    'fungi',
    '日本千叶县馆山市 Shioiri River 河口海岸 Station #4 的自然水生环境；菌株在 pH 8.0–9.0 YPD 筛选中获得',
    '待安全审核',
    FALSE,
    'S4 是从日本千叶县馆山市 Shioiri River 河口海岸自然水生环境分离的环境酵母。论文 Table 2 将其记录为 Candida intermedia，28S rRNA D1/D2 序列一致性为 100%，登录号为 LC438641；NCBI 序列记录当前将 LC438641 归为 Sungouiella intermedia（Taxonomy 45354）。S4 在初始 pH 3–10 的 YPD 中均表现出较高生长，是论文所测代表株中 pH 生长范围最宽的菌株之一。培养 3 天后，初始 pH 3–10 的培养基终点 pH 分别为 2.865、4.188、7.112、7.658、8.047、8.649、9.434 和 10.019。Table 3 中 S4 的 Durham 管发酵测试为阳性；论文将其列为生物乙醇候选菌株，但没有给出 S4 的乙醇产率、底物转化率或工业放大结果。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycotina; Pichiomycetes; Metschnikowiaceae; Sungouiella; Sungouiella intermedia'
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
SELECT s.id, v.alias_name, v.alias_type,
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 45354; accession LC438641'
FROM species s
CROSS JOIN (VALUES
    ('Sungouiella intermedia S4', 'ncbi-current-name'),
    ('Candida intermedia S4', 'paper-strain-name'),
    ('Candida intermedia', 'paper-species-name'),
    ('S4', 'strain'),
    ('S4 宽 pH 发酵酵母', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'sungouiella-intermedia-s4'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Sungouiella intermedia S4（论文名 Candida intermedia）在 Durham 管厌氧发酵测试中呈阳性。论文将其列为生物乙醇候选菌株，但没有给出 S4 的乙醇产量、糖转化率、产率或工业放大结果；相关生物乙醇性能不能由发酵阳性直接推断。',
       'medium',
       '10 mL YPD Durham 管厌氧培养 7 d、CO2 气体观察、28S rRNA D1/D2 测序',
       '宽 pH 酵母筛选、酸/碱波动的水生环境和后续生物乙醇性能评价',
       78
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
WHERE s.slug = 'sungouiella-intermedia-s4'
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
       'Sungouiella intermedia S4 在初始 pH 3–10 的 YPD 中均表现出较高生长；培养 3 天后，初始 pH 3.0、4.0、5.0、6.0、7.0、8.0、9.0 和 10.0 的终点 pH 分别为 2.865、4.188、7.112、7.658、8.047、8.649、9.434 和 10.019。该结果支持其作为宽 pH 生长和培养体系 pH 提升表型研究对象，但不等同于污染物降解或现场水体修复。',
       'high',
       'YPD pH 3–10 生长曲线、72 h 培养后的终点 pH 测定、28S rRNA D1/D2 测序和 NCBI accession LC438641',
       '酸/碱波动的水生环境、宽 pH 酵母比较和培养基 pH 中和表型研究',
       83
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
WHERE s.slug = 'sungouiella-intermedia-s4'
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
       'YPD：1.0% 酵母浸粉、2.0% 蛋白胨、2.0% D-(+)-葡萄糖；固体培养基另加 2.0% 琼脂；加入 0.01% 氯霉素抑制细菌',
       25.0, 25.0,
       3.0, 10.0,
       '筛选和生长测试为常规培养；Durham 管发酵测试在厌氧条件下进行，S4 结果为阳性',
       '初筛培养数日；生长曲线 72 h；pH 变化测定培养 3 d；发酵测试 7 d；预培养 24 h',
       '水样经 0.45 μm 膜过滤，沉积物用 0.8% 生理盐水稀释 10 倍；先在 pH 8.0 YPD 固体培养基筛选，再在 pH 9.0 YPD 中复筛；阳性株保存于 −80°C。S4 来自 Station #4：日本千叶县馆山市 Shioiri River 河口海岸。'
FROM species s
WHERE s.slug = 'sungouiella-intermedia-s4'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name LIKE 'YPD：1.0% 酵母浸粉%'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '按 NCBI Taxonomy 45354，LC438641 的序列记录为 Sungouiella intermedia，谱系为 Fungi、Ascomycota、Saccharomycotina、Pichiomycetes、Metschnikowiaceae、Sungouiella。论文将该菌株写作 Candida intermedia，项目保留论文名称作为别名。',
       '论文将二次筛选得到的菌株描述为酵母样微生物，但没有为 S4 单独提供可用于复核的菌落颜色、细胞尺寸或孢子形态数据。',
       'S4 的 28S rRNA D1/D2 序列与论文 Candida intermedia 参考序列一致性为 100%，登录号 LC438641；NCBI 当前记录为 Sungouiella intermedia。S4 在初始 pH 3–10 中均表现出较高生长，培养 3 d 后终点 pH 为 2.865–10.019；Durham 管发酵测试为阳性。',
       '来源为日本千叶县馆山市 Shioiri River 河口海岸 Station #4 的自然水生环境；S4 在 pH 8.0–9.0 的选择性筛选中获得。论文 Table 1 报告 Station #4 的水体 pH 为 8.08、NaCl 浓度为 0.25%，温度为 ND。',
       '适用于宽 pH 发酵酵母比较、培养体系 pH 提升表型和后续生物乙醇性能评价。现有论文不足以支持 S4 的乙醇产率、污染物降解、现场水处理、固定化运行或工业放大应用。',
       'Sungouiella/Candida intermedia 菌株需要菌株级生物安全审核。论文没有提供 S4 的致病性、毒力、抗性、环境释放或工业投加评价；条目保持 draft 和待安全审核。',
       'https://www.ncbi.nlm.nih.gov/nuccore/LC438641',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'sungouiella-intermedia-s4'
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
    'Molecular Phylogeny and Phenotypic Characterization of Yeasts with a Broad Range of pH Tolerance Isolated from Natural Aquatic Environments',
    'Naoto Urano; Ayaka Shirao; Yuka Naito; Masahiko Okai; Masami Ishida; Masachika Takashio',
    'Advances in Microbiology',
    2019,
    '10.4236/aim.2019.91005',
    'https://www.scirp.org/journal/paperinformation?paperid=89932',
    '中文编辑摘要：研究从日本关东地区自然水生环境中筛选出可在 pH 9.0 培养基中生长的酵母样菌株。S4 在论文中被鉴定为 Candida intermedia，28S rRNA 序列一致性为 100%，登录号 LC438641；NCBI 当前序列记录为 Sungouiella intermedia。S4 在初始 pH 3–10 的 YPD 中具有较高生长，培养 3 天后终点 pH 为 2.865–10.019，且 Durham 管发酵测试为阳性。研究将 S4 列为生物乙醇候选，但没有给出 S4 的乙醇产量或工业放大验证。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2019.91005')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Urano 等（2019）从日本关东地区自然水生环境中分离可在 pH 9.0 培养基中生长的酵母样菌株。S4 来自日本千叶县馆山市 Shioiri River 河口海岸 Station #4，论文 Table 2 将其鉴定为 Candida intermedia，28S rRNA D1/D2 序列一致性为 100%，登录号为 LC438641；NCBI 序列记录当前标注为 Sungouiella intermedia（Taxonomy 45354）。S4 在初始 pH 3–10 的 YPD 中均表现出较高生长；培养 3 天后，初始 pH 3.0、4.0、5.0、6.0、7.0、8.0、9.0 和 10.0 的终点 pH 分别为 2.865、4.188、7.112、7.658、8.047、8.649、9.434 和 10.019。Table 3 中 S4 发酵阳性，因此该证据同时支持宽 pH 生长、培养体系 pH 提升和发酵筛选候选地位，但没有证明其乙醇产率、污染物降解或现场水处理效果。',
       'high',
       83
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'sungouiella-intermedia-s4'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '同一研究的 Table 3 显示 S4 在 10 mL YPD、25°C、Durham 管厌氧培养 7 d 后发酵阳性。作者据此将 S4 列为生物乙醇候选菌株，但论文没有报告 S4 的乙醇浓度、产率、生产速率、糖利用谱或工业放大数据，因此本项目只记录发酵筛选阳性，不把它写成已验证的乙醇生产菌。',
       'medium',
       78
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'sungouiella-intermedia-s4'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '工业生物技术与环境微生物研究',
       '宽 pH 发酵酵母的筛选与培养基 pH 提升评价',
       '宽 pH 环境中的酵母可能同时具备生长、发酵和培养体系 pH 改变表型，但发酵阳性并不等于已有乙醇产率或工业工艺数据。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长、Durham 管发酵和培养 3 天后的终点 pH 测定评价 S4，同时保留 LC438641 的 NCBI 当前名称。',
       'S4 在 pH 3–10 条件下均具有较高生长，发酵测试为阳性，初始 pH 5.0 培养 3 天后终点 pH 为 7.112。该结果适合继续开展糖利用、乙醇产率、耐抑制物和安全评价，不代表已有工业化工艺。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'sungouiella-intermedia-s4'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '宽 pH 发酵酵母的筛选与培养基 pH 提升评价'
  );

COMMIT;
