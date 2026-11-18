-- 从 Urano et al. (2019) 补充论文中 Rhodosporidium fluviale N7 的宽 pH 生长和酸中和证据。
-- 该株的 LC438634 序列记录在 NCBI 中标注为 Rhodotorula sp. N7；本轮按序列级证据保守入库，保留论文名称和 Rhodosporidiobolus fluvialis 作为别名。
-- N7 在 Table 3 中为发酵阴性，因此不将其写入 fermentation 功能标签。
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
    'Fungi', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales',
    'Sporidiobolaceae', 'Rhodotorula', 'sp.',
    'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula sp. N7',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 1853554; accession LC438634 is annotated Rhodotorula sp. N7'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula sp. N7'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'rhodotorula-sp-n7',
    'Rhodotorula sp.',
    'N7 宽 pH 耐受酵母',
    t.id,
    'N7',
    'fungi',
    '日本静冈县 Senbongi Park 海岸采样站 #3 的自然水生环境；样品在 pH 8.0–9.0 筛选培养基中获得',
    '待安全审核',
    FALSE,
    'N7 是从日本自然水生环境中分离的环境酵母。Urano 等（2019）在论文 Table 2 中将 N7 鉴定为 Rhodosporidium fluviale，序列一致性为 100%，GenBank/DDBJ 登录号为 LC438634；但该登录号在 NCBI 序列记录中标注为 Rhodotorula sp. N7，NCBI Taxonomy 1853554 也将其置于未分类 Rhodotorula。为保留序列证据边界，项目主名使用 Rhodotorula sp. N7，并把论文名称和 Rhodosporidiobolus fluvialis 作为别名。N7 在初始 pH 3–9 的 YPD 培养基中表现出较高生长；初始 pH 4.0 和 5.0 培养 3 天后，培养基终点 pH 分别为 7.167 和 7.504。Table 3 中 N7 发酵阴性，因此不将其记录为发酵菌。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Microbotryomycetes; Sporidiobolales; Sporidiobolaceae; Rhodotorula; Rhodotorula sp. N7'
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
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 1853554/33190'
FROM species s
CROSS JOIN (VALUES
    ('Rhodotorula sp. N7', 'sequence-record-name'),
    ('Rhodosporidium fluviale N7', 'paper-strain-name'),
    ('Rodosporidium fluviale N7', 'paper-table-variant'),
    ('Rhodosporidium fluviale', 'historical-scientific-name'),
    ('Rhodosporidiobolus fluvialis', 'current-species-name'),
    ('N7', 'strain'),
    ('N7 宽 pH 耐受酵母', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'rhodotorula-sp-n7'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Rhodotorula sp. N7（论文名 Rhodosporidium fluviale）在代表性 pH 测试中表现出宽 pH 生长和酸性培养基 pH 提升：初始 pH 3–9 的 YPD 中具有较高生长，培养 3 天后初始 pH 4.0 和 5.0 的培养基终点 pH 分别为 7.167 和 7.504。该结果支持其作为 pH 中和表型研究对象，但 N7 在论文 Table 3 中发酵阴性，论文也没有测定其污染物降解或现场修复效果。',
       'medium',
       'YPD pH 梯度生长曲线、培养 3 天后的终点 pH 测定、Durham 管发酵测试、28S rRNA D1/D2 测序',
       '酸/碱波动的水生环境、酸性培养基自中和表型筛选和宽 pH 酵母比较研究',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
WHERE s.slug = 'rhodotorula-sp-n7'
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
       '筛选和生长测试为常规培养；发酵阴性结果来自 Durham 管测试',
       '初筛培养数日；生长曲线 72 h；pH 变化测定培养 3 d；发酵测试 7 d；预培养 24 h',
       '采自 Station #3（日本静冈县 Senbongi Park 海岸）。水样经 0.45 μm 过滤，沉积物用 0.8% 生理盐水稀释 10 倍；先在 pH 8.0 YPD 固体培养基筛选，再在 pH 9.0 YPD 中复筛；阳性株保存于 −80°C。'
FROM species s
WHERE s.slug = 'rhodotorula-sp-n7'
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
       '按 NCBI Taxonomy 1853554，LC438634 的序列记录为 Rhodotorula sp. N7，谱系为 Fungi、Basidiomycota、Pucciniomycotina、Microbotryomycetes、Sporidiobolales、Sporidiobolaceae、Rhodotorula；NCBI 另有 33190 物种记录 Rhodosporidiobolus fluvialis。论文将 N7 写作 Rhodosporidium fluviale，项目保留名称差异，不把冲突的序列注释强行合并成已确认种名。',
       '论文将 35 株二次筛选菌株描述为酵母样微生物，但没有为 N7 单独提供菌落颜色、细胞尺寸或孢子形态等可复核形态数据。',
       'N7 的 28S rRNA D1/D2 序列在论文 Table 2 中与 Rhodosporidium fluviale 参考序列为 100% 一致，登录号 LC438634；NCBI 序列记录当前标注为 Rhodotorula sp. N7。N7 在初始 pH 3–9 中具有较高生长，初始 pH 4.0 和 5.0 培养 3 天后终点 pH 为 7.167 和 7.504；Durham 管发酵测试为阴性。',
       '来源为日本静冈县 Senbongi Park 海岸 Station #3 的自然水生环境；该采样点水体 pH 7.55、NaCl 2.70%、温度 20.3°C，N7 在 pH 8.0–9.0 的选择性筛选中获得。',
       '适用于宽 pH 耐受酵母比较、酸性培养基 pH 中和表型和分子分类不一致性研究。现有论文不足以支持 N7 的发酵生产、污染物降解、现场水处理或工业放大应用。',
       'N7 是环境分离株，且论文名称与 NCBI 序列注释存在分类层级差异；论文没有提供菌株级致病性、毒力、抗性、环境释放或工业投加评价。条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'rhodotorula-sp-n7'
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
    '中文编辑摘要：研究从日本关东地区自然水生环境中筛选可在 pH 9.0 培养基生长的 35 株酵母样菌株。N7 在论文中被鉴定为 Rhodosporidium fluviale，28S rRNA 序列一致性为 100%，登录号 LC438634；NCBI 序列记录将该序列标注为 Rhodotorula sp. N7。N7 在初始 pH 3–9 的 YPD 中具有较高生长，初始 pH 4.0 和 5.0 培养 3 天后培养基终点 pH 分别为 7.167 和 7.504，但 Durham 管发酵测试为阴性。',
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
       'Urano 等（2019）从日本关东地区自然水生环境中分离 35 株能够在 pH 9.0 培养基中生长的酵母样菌株。N7 来自日本静冈县 Senbongi Park 海岸 Station #3，论文 Table 2 将其鉴定为 Rhodosporidium fluviale，28S rRNA D1/D2 序列一致性为 100%，登录号为 LC438634；但 NCBI 序列记录当前标注为 Rhodotorula sp. N7，Taxonomy 1853554 将其置于未分类 Rhodotorula。N7 在初始 pH 3–9 的 YPD 中表现出较高生长；培养 3 天后，初始 pH 4.0 和 5.0 的培养基终点 pH 分别为 7.167 和 7.504，初始 pH 6.0–10.0 的终点 pH 也均高于 7.0。Table 3 中 N7 发酵阴性，因此该证据支持的是 pH 中和表型而非发酵功能，也没有证明污染物降解或现场水处理效果。',
       'high',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'rhodotorula-sp-n7'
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
       '宽 pH 条件下酵母的酸性培养基 pH 中和筛选',
       '酸/碱波动环境中的酵母可能改变培养体系 pH，但论文名称、序列数据库注释和功能表型需要分开记录，不能将 pH 变化直接解释成发酵或污染物降解。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长和培养 3 天后的终点 pH 测定评价 N7，同时保留 LC438634 的 NCBI 注释边界。',
       'N7 在 pH 3–9 条件下具有较高生长，初始 pH 4.0 和 5.0 培养 3 天后终点 pH 分别为 7.167 和 7.504；但 N7 发酵阴性，且没有现场水处理、污染物降解或工业放大结果。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'rhodotorula-sp-n7'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '宽 pH 条件下酵母的酸性培养基 pH 中和筛选'
  );

COMMIT;
