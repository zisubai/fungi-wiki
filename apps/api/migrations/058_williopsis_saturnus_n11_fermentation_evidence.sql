-- 从 Urano et al. (2019) 补充论文中 Cyberlindnera saturnus N11（NCBI 当前名称 Williopsis saturnus）的发酵、宽 pH 生长和 pH 中和证据。
-- 本轮只添加 N11；论文中的其他菌株不作为本轮新增条目。
-- 论文证明的是筛选条件下的发酵阳性、pH 3–9 生长和培养基 pH 变化，不等同于 N11 已完成乙醇产率或工业放大验证。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Saccharomycetes', 'Phaffomycetales',
    'Wickerhamomycetaceae', 'Williopsis', 'saturnus',
    'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Phaffomycetales; Wickerhamomycetaceae; Williopsis; Williopsis saturnus',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 907340; paper name Cyberlindnera saturnus'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Phaffomycetales; Wickerhamomycetaceae; Williopsis; Williopsis saturnus'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'williopsis-saturnus-n11',
    'Williopsis saturnus',
    'N11 宽 pH 发酵酵母',
    t.id,
    'N11',
    'fungi',
    '日本静冈县 Senbongi Park 海岸采样站 #3 的自然水生环境；样品在 pH 8.0–9.0 筛选培养基中获得',
    '待安全审核',
    FALSE,
    'N11 是从日本自然水生环境中分离的环境酵母。论文使用名称 Cyberlindnera saturnus，28S rRNA D1/D2 序列一致性为 100%，GenBank/DDBJ 登录号为 LC438638；NCBI Taxonomy 907340 当前记录名称为 Williopsis saturnus，并将 Cyberlindnera saturnus 列为异名。N11 在 Durham 管厌氧发酵测试中为阳性，是论文列出的生物乙醇候选菌株之一；在初始 pH 3–9 的 YPD 中表现出较高生长。培养 3 天后，初始 pH 3.0 和 4.0 的培养基终点 pH 分别为 4.272 和 7.433，初始 pH 5.0 时为 7.950。论文没有给出 N11 的乙醇产量、底物转化率或工业放大结果，因此本条目只记录研究级发酵、宽 pH 生长和 pH 中和证据。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycotina; Saccharomycetes; Phaffomycetales; Wickerhamomycetaceae; Williopsis; Williopsis saturnus'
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
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 907340'
FROM species s
CROSS JOIN (VALUES
    ('Williopsis saturnus N11', 'strain-name'),
    ('Cyberlindnera saturnus N11', 'paper-strain-name'),
    ('Cyberlindnera saturnus', 'historical-scientific-name'),
    ('Williopsis beijerinckii', 'synonym'),
    ('Hansenula saturnus', 'synonym'),
    ('Lindnera saturnus', 'synonym'),
    ('N11', 'strain'),
    ('N11 宽 pH 发酵酵母', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'williopsis-saturnus-n11'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Williopsis saturnus（论文名 Cyberlindnera saturnus）N11 在 Durham 管发酵测试中显示发酵阳性，是论文列出的 8 株、6 个物种发酵候选菌之一。N11 在初始 pH 3–9 的 YPD 培养基中表现出较高生长，初始 pH 4.0 和 5.0 培养 3 天后培养基终点 pH 分别为 7.433 和 7.950，说明其具有研究级宽 pH 生长和酸中和表型。论文只提出其作为生物乙醇候选，不提供 N11 的乙醇产量、转化率、产率或工业放大验证。',
       'medium',
       'YPD 培养、Durham 管厌氧发酵测试、pH 3–10 生长曲线、培养 3 天后的终点 pH 测定、28S rRNA D1/D2 测序',
       '酸/碱波动的水生环境、宽 pH 发酵筛选和纤维素水解液发酵候选研究',
       83
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
WHERE s.slug = 'williopsis-saturnus-n11'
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
       'Williopsis saturnus N11 在初始 pH 3–9 的 YPD 中表现出较高生长，并在培养 3 天后使初始 pH 4.0 和 5.0 的培养基终点 pH 分别达到 7.433 和 7.950；初始 pH 3.0 时终点 pH 为 4.272。该结果支持其作为 pH 中和表型研究对象，但论文没有对 N11 单独测定铵离子释放速率，也没有证明现场酸性水修复效果。',
       'medium',
       'YPD pH 梯度生长曲线、培养 3 天后的终点 pH 测定和 28S rRNA D1/D2 测序',
       '酸性培养基中和、宽 pH 酵母比较和环境微生物表型研究',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
WHERE s.slug = 'williopsis-saturnus-n11'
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
       '采自 Station #3（日本静冈县 Senbongi Park 海岸）。水样经 0.45 μm 过滤，沉积物用 0.8% 生理盐水稀释 10 倍；先在 pH 8.0 YPD 固体培养基筛选，再在 pH 9.0 YPD 中复筛；阳性株保存于 −80°C。'
FROM species s
WHERE s.slug = 'williopsis-saturnus-n11'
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
       '按 NCBI Taxonomy 907340 的当前记录，N11 属于 Fungi、Ascomycota、Saccharomycotina、Saccharomycetes、Phaffomycetales、Wickerhamomycetaceae、Williopsis、Williopsis saturnus；论文使用 Cyberlindnera saturnus，项目保留为历史/论文名称。',
       '论文通过显微观察将 35 株二次筛选菌株描述为酵母样微生物，但没有为 N11 单独提供可用于复核的菌落颜色、细胞尺寸或孢子形态数据。',
       'N11 的 28S rRNA D1/D2 序列与 Cyberlindnera saturnus 参考序列一致性为 100%，登录号 LC438638；NCBI 序列记录当前使用 Williopsis saturnus。N11 在 YPD 初始 pH 3–9 条件下表现出较高生长，Durham 管测试为发酵阳性；初始 pH 3.0、4.0 和 5.0 培养 3 天后的终点 pH 分别为 4.272、7.433 和 7.950。',
       '来源为日本静冈县 Senbongi Park 海岸 Station #3 的自然水生环境；该采样点水体 pH 7.55、NaCl 2.70%、温度 20.3°C，N11 在 pH 8.0–9.0 的选择性筛选中获得。',
       '适用于宽 pH 耐受酵母筛选、酸性水解液发酵前评价、pH 自中和表型研究及生物乙醇候选菌比较。现有论文不足以支持 N11 的乙醇产率、工业放大或纤维素水解液直接发酵性能。',
       'N11 是环境分离株；论文没有提供菌株级致病性、毒力、抗性、环境释放或工业投加评价。条目保持 draft 和待安全审核；不能仅凭发酵阳性或 pH 耐受推断食品、人体或开放环境应用安全。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'williopsis-saturnus-n11'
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
    '中文编辑摘要：研究从日本关东地区自然水生环境中筛选出可在 pH 9.0 培养基生长的 35 株酵母样菌株。N11 被论文鉴定为 Cyberlindnera saturnus，28S rRNA 序列一致性为 100%，登录号 LC438638；NCBI 当前记录名称为 Williopsis saturnus。N11 在 Durham 管发酵测试中呈阳性，在初始 pH 3–9 的 YPD 中具有较高生长；初始 pH 3.0、4.0 和 5.0 培养 3 天后的终点 pH 分别为 4.272、7.433 和 7.950。研究将 N11 列为生物乙醇候选，但没有给出其乙醇产量或工业放大验证。',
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
       'Urano 等（2019）从日本关东地区自然水生环境中分离 35 株能够在 pH 9.0 培养基中生长的酵母样菌株。N11 来自日本静冈县 Senbongi Park 海岸 Station #3，论文依据 28S rRNA D1/D2 序列将其鉴定为 Cyberlindnera saturnus，序列一致性为 100%，GenBank/DDBJ 登录号为 LC438638；NCBI Taxonomy 907340 当前记录名称为 Williopsis saturnus。N11 在 Durham 管、10 mL YPD、25°C、厌氧 7 d 条件下发酵阳性；在 YPD 初始 pH 3–9 条件下表现出较高生长。培养 3 d 后，初始 pH 3.0、4.0 和 5.0 的终点 pH 分别为 4.272、7.433 和 7.950；初始 pH 6.0–10.0 的终点 pH 也均高于 7.0。该证据支持其作为宽 pH 发酵和 pH 中和候选研究对象，但没有证明 N11 的乙醇产率、底物转化率、纤维素水解液性能或工业放大效果。',
       'high',
       83
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'williopsis-saturnus-n11'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '同一研究显示，Williopsis saturnus N11 在初始 pH 3–9 的 YPD 中表现出较高生长；培养 3 d 后，初始 pH 3.0、4.0 和 5.0 的培养基终点 pH 分别为 4.272、7.433 和 7.950。N11 属于论文所述在酸性培养基中表现 pH 提升的代表性菌株。该证据支持培养体系内的 pH 中和表型，不支持将其直接解释为污染物降解、自然水体修复或开放环境投放能力。',
       'high',
       80
FROM species s
JOIN function_tags ft ON ft.code = 'ph-neutralization'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'williopsis-saturnus-n11'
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
       '宽 pH 条件下的酵母发酵与培养基 pH 中和筛选',
       '酸或碱预处理会给生物质水解液带来 pH 应激，需要筛选能够在宽 pH 范围内生长并保持发酵活性的酵母候选株。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长、Durham 管发酵和培养后终点 pH 测定评价 N11。',
       'N11 在 pH 3–9 条件下具有较高生长，发酵测试为阳性，初始 pH 4.0 和 5.0 培养 3 天后终点 pH 分别为 7.433 和 7.950。该结果适合继续开展菌株级乙醇产率、糖利用谱、抑制物耐受和水解液验证，不代表已有工业化工艺。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'williopsis-saturnus-n11'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '宽 pH 条件下的酵母发酵与培养基 pH 中和筛选'
  );

COMMIT;
