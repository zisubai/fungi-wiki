-- 从 Urano et al. (2019) 补充论文中 Candida sp. S1 的发酵、pH 4–8 生长和培养基 pH 中和证据。
-- 本轮只添加属级未分类菌株 S1；论文没有完成其种级命名，NCBI accession LC438639 也标注为 [Candida] sp. uncertain placement。
-- 论文证明的是筛选条件下的发酵阳性、宽 pH 表型和培养基 pH 变化，不等同于 S1 已完成乙醇产率或工业放大验证。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales',
    NULL, 'Candida', 'sp.',
    'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Saccharomycetales; unclassified Saccharomycetales; [Candida] sp. S1',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 1853550; accession LC438639 is [Candida] sp. uncertain placement'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Saccharomycetales; unclassified Saccharomycetales; [Candida] sp. S1'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'candida-sp-s1',
    '[Candida] sp.',
    '未分类 Candida 酵母 S1',
    t.id,
    'S1',
    'fungi',
    '日本千叶县馆山市 Shioiri River 河口海岸采样站 #4 的自然水生环境；样品在 pH 8.0–9.0 筛选培养基中获得',
    '待安全审核',
    FALSE,
    'S1 是从日本自然水生环境中分离的属级未分类酵母。论文将其记录为 Candida sp.，28S rRNA D1/D2 序列一致性为 100%，GenBank/DDBJ 登录号为 LC438639；NCBI 序列记录将其标注为 [Candida] sp.（uncertain placement），Taxonomy 1853550 将其置于未分类 Saccharomycetales，未完成种级分类。S1 在 Durham 管厌氧发酵测试中为阳性，是论文列出的生物乙醇候选菌株之一；在初始 pH 4–8 的 YPD 中表现出较高生长。培养 3 天后，初始 pH 4.0 和 5.0 的培养基终点 pH 分别为 5.046 和 7.484。论文没有给出 S1 的乙醇产量、底物转化率或工业放大结果，因此本条目只记录研究级属级发酵、pH 耐受和培养基 pH 中和证据。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Saccharomycetales; unclassified Saccharomycetales; [Candida] sp. S1'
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
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 1853550'
FROM species s
CROSS JOIN (VALUES
    ('[Candida] sp. S1', 'sequence-record-name'),
    ('Candida sp. S1', 'paper-strain-name'),
    ('Candida sp.', 'genus-level-name'),
    ('S1', 'strain'),
    ('未分类 Candida 酵母 S1', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'candida-sp-s1'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '[Candida] sp. S1 在 Durham 管发酵测试中显示发酵阳性，是论文列出的 8 株、6 个物种发酵候选菌株之一。S1 在初始 pH 4–8 的 YPD 培养基中表现出较高生长，并在初始 pH 5.0 培养 3 天后使培养基终点 pH 达到 7.484。论文只提出其作为生物乙醇候选，不提供 S1 的乙醇产量、转化率、产率或工业放大验证；该菌株仍未完成种级分类。',
       'medium',
       'YPD 培养、Durham 管厌氧发酵测试、pH 3–10 生长曲线、培养 3 天后的终点 pH 测定、28S rRNA D1/D2 测序',
       '酸/碱波动的水生环境、宽 pH 发酵筛选和属级未分类酵母研究',
       77
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
WHERE s.slug = 'candida-sp-s1'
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
       '[Candida] sp. S1 在初始 pH 4–8 的 YPD 中表现出较高生长，并在培养 3 天后使初始 pH 5.0 的培养基终点 pH 达到 7.484；初始 pH 4.0 时终点 pH 为 5.046。该结果支持其作为 pH 中和表型研究对象，但论文没有对 S1 单独测定铵离子释放速率，也没有证明现场酸性水修复效果。',
       'medium',
       'YPD pH 梯度生长曲线、培养 3 天后的终点 pH 测定和 28S rRNA D1/D2 测序',
       '酸性培养基中和、宽 pH 酵母比较和环境微生物表型研究',
       76
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
WHERE s.slug = 'candida-sp-s1'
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
       '筛选和生长测试为常规培养；Durham 管发酵测试在厌氧条件下进行',
       '初筛培养数日；生长曲线 72 h；pH 变化测定培养 3 d；发酵测试 7 d；预培养 24 h',
       '采自 Station #4（日本千叶县馆山市 Shioiri River 河口海岸）。水样经 0.45 μm 过滤，沉积物用 0.8% 生理盐水稀释 10 倍；先在 pH 8.0 YPD 固体培养基筛选，再在 pH 9.0 YPD 中复筛；阳性株保存于 −80°C。'
FROM species s
WHERE s.slug = 'candida-sp-s1'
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
       '按 NCBI Taxonomy 1853550，LC438639 的序列记录为 [Candida] sp.，谱系为 Fungi、Ascomycota、Saccharomycotina、Saccharomycetes、Saccharomycetales、unclassified Saccharomycetales；本文只支持 Candida 属级或 Candida 样属级记录，不补写具体种。',
       '论文通过显微观察将 35 株二次筛选菌株描述为酵母样微生物，但没有为 S1 单独提供可用于复核的菌落颜色、细胞尺寸或孢子形态数据。',
       'S1 的 28S rRNA D1/D2 序列与论文 Candida sp. 参考序列一致性为 100%，登录号 LC438639；NCBI 序列记录标注为 [Candida] sp. uncertain placement。S1 在 YPD 初始 pH 4–8 条件下表现出较高生长，Durham 管测试为发酵阳性；初始 pH 4.0 和 5.0 培养 3 天后的终点 pH 分别为 5.046 和 7.484。',
       '来源为日本千叶县馆山市 Shioiri River 河口海岸 Station #4 的自然水生环境；S1 在 pH 8.0–9.0 的选择性筛选中获得。',
       '适用于宽 pH 耐受酵母筛选、酸性水解液发酵前评价、pH 自中和表型研究及未分类酵母的后续分子鉴定。现有论文不足以支持 S1 的乙醇产率、工业放大、纤维素水解液直接发酵或种级生物学结论。',
       'Candida 属和未分类酵母条目需要菌株级生物安全审核。论文没有提供 S1 的致病性、毒力、抗性、环境释放或工业投加评价；条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'candida-sp-s1'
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
    '中文编辑摘要：研究从日本关东地区自然水生环境中筛选出可在 pH 9.0 培养基生长的 35 株酵母样菌株。S1 被论文记录为 Candida sp.，28S rRNA 序列一致性为 100%，登录号 LC438639；NCBI 序列记录将其标注为 [Candida] sp. uncertain placement。S1 在 Durham 管发酵测试中呈阳性，在初始 pH 4–8 的 YPD 中具有较高生长；初始 pH 4.0 和 5.0 培养 3 天后的终点 pH 分别为 5.046 和 7.484。研究将 S1 列为生物乙醇候选，但没有给出其乙醇产量、种级分类或工业放大验证。',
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
       'Urano 等（2019）从日本关东地区自然水生环境中分离 35 株能够在 pH 9.0 培养基中生长的酵母样菌株。S1 来自日本千叶县馆山市 Shioiri River 河口海岸 Station #4，论文将其记录为 Candida sp.，28S rRNA D1/D2 序列一致性为 100%，GenBank/DDBJ 登录号为 LC438639；NCBI Taxonomy 1853550 当前将其置于未分类 Saccharomycetales，并标注为 [Candida] sp. uncertain placement。S1 在 Durham 管、10 mL YPD、25°C、厌氧 7 d 条件下发酵阳性；在 YPD 初始 pH 4–8 条件下表现出较高生长。培养 3 d 后，初始 pH 4.0 和 5.0 的终点 pH 分别为 5.046 和 7.484。该证据支持其作为属级宽 pH 发酵和 pH 中和候选研究对象，但没有证明 S1 的乙醇产率、底物转化率、纤维素水解液性能或工业放大效果。',
       'medium',
       77
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'candida-sp-s1'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '同一研究显示，[Candida] sp. S1 在初始 pH 4–8 的 YPD 中表现出较高生长；培养 3 d 后，初始 pH 4.0 和 5.0 的培养基终点 pH 分别为 5.046 和 7.484。S1 属于论文所述在酸性培养基中表现 pH 提升的代表性菌株。该证据支持培养体系内的 pH 中和表型，不支持将其直接解释为污染物降解、自然水体修复或开放环境投放能力。',
       'medium',
       76
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'candida-sp-s1'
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
       '未分类 Candida 样酵母的宽 pH 发酵与培养基 pH 中和筛选',
       '自然环境中的未分类酵母可能具有发酵和 pH 耐受表型，但种级身份不确定会影响安全评价、性能外推和工艺选择。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长、Durham 管发酵和培养后终点 pH 测定评价 S1，同时保留其未分类边界。',
       'S1 在 pH 4–8 条件下具有较高生长，发酵测试为阳性，初始 pH 5.0 培养 3 天后终点 pH 为 7.484。该结果适合继续开展菌株级鉴定、乙醇产率、糖利用谱和安全评价，不代表已有工业化工艺。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'candida-sp-s1'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '未分类 Candida 样酵母的宽 pH 发酵与培养基 pH 中和筛选'
  );

COMMIT;
