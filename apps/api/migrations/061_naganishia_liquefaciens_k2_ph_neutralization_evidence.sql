-- 从 Urano et al. (2019) 补充 K2 菌株的宽 pH 生长和培养基 pH 提升证据。
-- 论文写作 Cryptococcus liquefaciens / Cryptococcus liquefacience；NCBI accession LC438616 当前记录为 Naganishia liquefaciens，
-- 因此主条目采用 NCBI 当前名称，并保留论文名称作为别名。K2 的 Durham 管发酵测试为阴性，不加入 fermentation 标签。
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
    'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Filobasidiales',
    'Filobasidiaceae', 'Naganishia', 'liquefaciens',
    'Fungi; Basidiomycota; Agaricomycotina; Tremellomycetes; Filobasidiales; Filobasidiaceae; Naganishia; Naganishia liquefaciens',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 104408; accession LC438616'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Agaricomycotina; Tremellomycetes; Filobasidiales; Filobasidiaceae; Naganishia; Naganishia liquefaciens'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'naganishia-liquefaciens-k2',
    'Naganishia liquefaciens',
    'K2 宽 pH 耐受酵母',
    t.id,
    'K2',
    'fungi',
    '日本东京葛西临海公园海岸 Station #2 的自然水生环境；菌株在 pH 8.0–9.0 YPD 筛选中获得',
    '待安全审核',
    FALSE,
    'K2 是从日本东京葛西临海公园海岸自然水生环境分离的环境酵母。论文 Table 2 将其记录为 Cryptococcus liquefaciens，28S rRNA D1/D2 序列一致性为 100%，登录号为 LC438616；论文图注中另有 Cryptococcus liquefacience 的拼写变体。NCBI 序列记录当前将 LC438616 归为 Naganishia liquefaciens（Taxonomy 104408），并把 Cryptococcus liquefaciens 作为同物异名。K2 在初始 pH 4–8 的 YPD 中表现出较高生长；培养 3 天后，初始 pH 3–10 的培养基终点 pH 分别为 4.842、6.858、7.650、8.084、8.543、8.825、9.513 和 10.242。Table 3 中 K2 的 Durham 管发酵测试为阴性，因此本条目只记录宽 pH 生长和培养体系 pH 提升，不把 K2 记录为发酵菌。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Agaricomycotina; Tremellomycetes; Filobasidiales; Filobasidiaceae; Naganishia; Naganishia liquefaciens'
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
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 104408; accession LC438616'
FROM species s
CROSS JOIN (VALUES
    ('Naganishia liquefaciens K2', 'ncbi-current-name'),
    ('Cryptococcus liquefaciens K2', 'paper-strain-name'),
    ('Cryptococcus liquefacience K2', 'paper-figure-variant'),
    ('Cryptococcus liquefaciens', 'synonym'),
    ('K2', 'strain'),
    ('K2 宽 pH 耐受酵母', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'naganishia-liquefaciens-k2'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Naganishia liquefaciens K2（论文名 Cryptococcus liquefaciens）在初始 pH 4–8 的 YPD 培养基中表现出较高生长。培养 3 天后，初始 pH 3.0、4.0、5.0、6.0、7.0、8.0、9.0 和 10.0 的终点 pH 分别为 4.842、6.858、7.650、8.084、8.543、8.825、9.513 和 10.242。该结果支持其作为培养体系 pH 提升表型研究对象，但不等同于污染物降解、现场水体修复或开放环境投放能力。',
       'medium',
       'YPD pH 3–10 生长曲线、72 h 培养后的终点 pH 测定、28S rRNA D1/D2 测序和 NCBI accession LC438616',
       '酸/碱波动的水生环境、宽 pH 酵母比较和培养基 pH 中和表型研究',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
WHERE s.slug = 'naganishia-liquefaciens-k2'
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
       '筛选和生长测试为常规培养；Durham 管发酵测试在厌氧条件下进行，K2 结果为阴性',
       '初筛培养数日；生长曲线 72 h；pH 变化测定培养 3 d；发酵测试 7 d；预培养 24 h',
       '水样经 0.45 μm 膜过滤，沉积物用 0.8% 生理盐水稀释 10 倍；先在 pH 8.0 YPD 固体培养基筛选，再在 pH 9.0 YPD 中复筛；阳性株保存于 −80°C。K2 来自 Station #2：日本东京葛西临海公园海岸。'
FROM species s
WHERE s.slug = 'naganishia-liquefaciens-k2'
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
       '按 NCBI Taxonomy 104408，LC438616 的序列记录为 Naganishia liquefaciens，谱系为 Fungi、Basidiomycota、Agaricomycotina、Tremellomycetes、Filobasidiales、Filobasidiaceae、Naganishia；序列记录注明 Cryptococcus liquefaciens 为同物异名。',
       '论文将二次筛选得到的菌株描述为酵母样微生物，但没有为 K2 单独提供可用于复核的菌落颜色、细胞尺寸或孢子形态数据。',
       'K2 的 28S rRNA D1/D2 序列与论文 Cryptococcus liquefaciens 参考序列一致性为 100%，登录号 LC438616；NCBI 当前记录为 Naganishia liquefaciens。K2 在初始 pH 4–8 中具有较高生长，培养 3 d 后各初始 pH 条件的终点 pH 为 4.842–10.242；Durham 管发酵测试为阴性。',
       '来源为日本东京葛西临海公园海岸 Station #2 的自然水生环境；K2 在 pH 8.0–9.0 的选择性筛选中获得。论文 Table 1 汇总了采样点的环境测量，但本条目不补写未在当前证据链中逐项复核的 Station #2 数值。',
       '适用于宽 pH 耐受酵母比较、培养体系 pH 提升表型和序列名称变更追踪。现有论文不足以支持 K2 的发酵生产、污染物降解、现场水处理、固定化运行或工业放大应用。',
       'Naganishia 属环境分离株需要菌株级生物安全审核。论文没有提供 K2 的致病性、毒力、抗性、环境释放或工业投加评价；条目保持 draft 和待安全审核。',
       'https://www.ncbi.nlm.nih.gov/nuccore/LC438616',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'naganishia-liquefaciens-k2'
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
    '中文编辑摘要：研究从日本关东地区自然水生环境中筛选出可在 pH 9.0 培养基中生长的酵母样菌株。K2 在论文中被鉴定为 Cryptococcus liquefaciens，28S rRNA 序列一致性为 100%，登录号 LC438616；NCBI 当前序列记录为 Naganishia liquefaciens，并注明 Cryptococcus liquefaciens 为同物异名。K2 在初始 pH 4–8 的 YPD 中具有较高生长，培养 3 天后各初始 pH 条件的终点 pH 为 4.842–10.242，但 Durham 管发酵测试为阴性。',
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
       'Urano 等（2019）从日本关东地区自然水生环境中分离可在 pH 9.0 培养基中生长的酵母样菌株。K2 来自日本东京葛西临海公园海岸 Station #2，论文 Table 2 将其鉴定为 Cryptococcus liquefaciens，28S rRNA D1/D2 序列一致性为 100%，登录号为 LC438616；NCBI 序列记录当前标注为 Naganishia liquefaciens（Taxonomy 104408），并注明 Cryptococcus liquefaciens 为同物异名。K2 在初始 pH 4–8 的 YPD 中表现出较高生长；培养 3 天后，初始 pH 3.0、4.0、5.0、6.0、7.0、8.0、9.0 和 10.0 的终点 pH 分别为 4.842、6.858、7.650、8.084、8.543、8.825、9.513 和 10.242。Table 3 中 K2 发酵阴性，因此该证据支持的是宽 pH 生长和培养体系 pH 提升表型，而不是发酵功能，也没有证明污染物降解或现场水处理效果。',
       'high',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'naganishia-liquefaciens-k2'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '环境生物技术与微生物分类研究',
       '宽 pH 条件下酵母的培养基 pH 提升表型筛选',
       '自然水生环境中的酵母可能在较宽 pH 范围内生长并改变培养体系 pH，但论文名称、序列数据库注释和发酵表型需要分开记录。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长和培养 3 天后的终点 pH 测定评价 K2，同时保留 LC438616 的 NCBI 当前名称和论文同物异名关系。',
       'K2 在 pH 4–8 条件下具有较高生长，初始 pH 5.0 培养 3 天后终点 pH 为 7.650；但 K2 发酵阴性，且没有污染物降解、现场水处理或工业放大结果。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'naganishia-liquefaciens-k2'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '宽 pH 条件下酵母的培养基 pH 提升表型筛选'
  );

COMMIT;
