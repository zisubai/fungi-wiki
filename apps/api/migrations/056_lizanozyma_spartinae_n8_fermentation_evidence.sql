-- 从 Urano et al. (2019) 补充论文中 Scheffersomyces spartinae N8（NCBI 当前名称 Lizanozyma spartinae）的宽 pH 生长、发酵和酸中和证据。
-- 本轮只添加 N8 这一株未重复酵母；同文中的其他代表菌株不作为本轮新增条目。
-- 论文证明的是筛选条件下的发酵阳性、宽 pH 生长和培养基 pH 变化，不等同于已经完成的乙醇产率或工业放大验证。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Pichiomycetes', 'Serinales',
    'Debaryomycetaceae', 'Lizanozyma', 'spartinae',
    'Fungi; Ascomycota; Pichiomycetes; Serinales; Debaryomycetaceae; Lizanozyma; Lizanozyma spartinae',
    'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 45513; paper name Scheffersomyces spartinae'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Pichiomycetes; Serinales; Debaryomycetaceae; Lizanozyma; Lizanozyma spartinae'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'lizanozyma-spartinae-n8',
    'Lizanozyma spartinae',
    'N8 宽 pH 耐受酵母',
    t.id,
    'N8',
    'fungi',
    '日本静冈县 Senbongi Park 海岸采样站 #3 的自然水生环境；样品在 pH 8.0–9.0 筛选培养基中获得',
    '待安全审核',
    FALSE,
    'N8 是从日本关东地区自然水生环境中分离的酵母。Urano 等（2019）依据 28S rRNA D1/D2 序列将其鉴定为 Scheffersomyces spartinae，序列一致性为 100%，GenBank/DDBJ 登录号为 LC438635；NCBI Taxonomy 45513 当前将该物种记录为 Lizanozyma spartinae，并将 Scheffersomyces spartinae 列为异名。N8 在初始 pH 3–9 的 YPD 培养基中表现出较高生长，并在 Durham 管发酵测试中为阳性；在初始 pH 5.0 培养 3 天后，培养基 pH 升至 >7.0。论文将 N8 与其他发酵阳性菌株视为生物乙醇候选，但没有给出 N8 的乙醇产量、底物转化率或工业放大结果，因此本条目只记录研究级发酵和 pH 耐受证据。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Pichiomycetes; Serinales; Debaryomycetaceae; Lizanozyma; Lizanozyma spartinae'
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
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005; NCBI Taxonomy 45513'
FROM species s
CROSS JOIN (VALUES
    ('Lizanozyma spartinae N8', 'strain-name'),
    ('Scheffersomyces spartinae N8', 'paper-strain-name'),
    ('Scheffersomyces spartinae', 'historical-scientific-name'),
    ('N8', 'strain'),
    ('N8 宽 pH 耐受酵母', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'lizanozyma-spartinae-n8'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Lizanozyma spartinae（论文名 Scheffersomyces spartinae）N8 在 Durham 管发酵测试中显示发酵阳性，是论文列出的 8 株、6 个物种发酵候选菌之一。该株在初始 pH 3–9 的 YPD 培养基中表现出较高生长，并可在初始 pH 5.0 培养 3 天后使培养基 pH 升至 >7.0，说明其具有研究级宽 pH 生长和酸中和表型。论文只提出其作为生物乙醇候选，不提供 N8 的乙醇产量、转化率、产率或工业放大验证。',
       'medium',
       'YPD 培养、Durham 管厌氧发酵测试、pH 3–10 生长曲线、培养 3 天后的终点 pH 测定、28S rRNA D1/D2 测序',
       '酸/碱波动的水生环境、宽 pH 发酵筛选和纤维素水解液发酵候选研究',
       82
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
WHERE s.slug = 'lizanozyma-spartinae-n8'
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
WHERE s.slug = 'lizanozyma-spartinae-n8'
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
       '按 NCBI Taxonomy 45513 的当前记录，N8 属于 Fungi、Ascomycota、Pichiomycetes、Serinales、Debaryomycetaceae、Lizanozyma、Lizanozyma spartinae。论文使用的名称是 Scheffersomyces spartinae，项目保留为历史/论文别名。',
       '论文通过显微观察将 35 株二次筛选菌株描述为酵母样微生物，但没有为 N8 单独提供可用于复核的菌落颜色、细胞尺寸或孢子形态数据。',
       'N8 的 28S rRNA D1/D2 序列与 Scheffersomyces spartinae 参考序列一致性为 100%，登录号 LC438635；在 YPD 初始 pH 3–9 条件下表现出较高生长，Durham 管测试为发酵阳性，并在初始 pH 5.0 培养 3 天后将培养基 pH 提高到 >7.0。',
       '来源为日本静冈县 Senbongi Park 海岸 Station #3 的自然水生环境；该采样点水体 pH 7.55、NaCl 2.70%、温度 20.3°C，N8 在 pH 8.0–9.0 的选择性筛选中获得。',
       '适用于宽 pH 耐受酵母筛选、酸性水解液发酵前评价、pH 自中和表型研究及生物乙醇候选菌比较。现有论文不足以支持 N8 的乙醇产率、工业放大或纤维素水解液直接发酵性能。',
       'N8 是环境分离株；论文没有提供菌株级致病性、毒力、抗性、环境释放或工业投加评价。条目保持 draft 和待安全审核；不能仅凭“发酵阳性”或 pH 耐受推断食品、人体或开放环境应用安全。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'lizanozyma-spartinae-n8'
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
    '中文编辑摘要：研究从日本关东地区 4 个自然水生环境中筛选出可在 pH 9.0 培养基生长的 35 株酵母样菌株。N8 被论文鉴定为 Scheffersomyces spartinae，28S rRNA 序列一致性为 100%，登录号 LC438635。N8 在初始 pH 3–9 的 YPD 中具有较高生长，并在 Durham 管发酵测试中呈阳性；初始 pH 5.0 培养 3 天后，其代表性培养基 pH 升至 >7.0。研究将 N8 列为生物乙醇候选，但没有给出其乙醇产量或工业放大验证。',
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
       'Urano 等（2019）从日本关东地区自然水生环境中分离 35 株能够在 pH 9.0 培养基中生长的酵母样菌株。N8 来自日本静冈县 Senbongi Park 海岸 Station #3，论文依据 28S rRNA D1/D2 序列将其鉴定为 Scheffersomyces spartinae，序列一致性为 100%，GenBank/DDBJ 登录号为 LC438635；NCBI Taxonomy 45513 当前记录的名称为 Lizanozyma spartinae。N8 在 YPD 初始 pH 3–9 条件下表现出较高生长，在 Durham 管厌氧发酵测试中为阳性；在初始 pH 5.0 培养 3 天后，培养基 pH 升至 >7.0。该证据支持其作为宽 pH 发酵筛选和生物乙醇候选研究对象，但没有证明 N8 的乙醇产率、底物转化率、纤维素水解液性能或工业放大效果。',
       'high',
       82
FROM species s
JOIN function_tags ft ON ft.code = 'fermentation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91005')
WHERE s.slug = 'lizanozyma-spartinae-n8'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '工业生物技术与生物乙醇研究',
       '宽 pH 条件下的酵母发酵候选筛选',
       '酸或碱预处理会使生物质水解液产生 pH 应激；常规发酵菌株在中和、耐受和发酵之间可能存在工艺衔接问题。',
       '从自然水生环境筛选可在 pH 9.0 生长的酵母，使用 28S rRNA 鉴定、YPD pH 梯度生长、Durham 管发酵和培养后终点 pH 测定评价 N8。',
       'N8 在 pH 3–9 条件下具有较高生长，发酵测试为阳性，初始 pH 5.0 培养 3 天后培养基 pH 升至 >7.0。该结果适合继续开展菌株级乙醇产率、糖利用谱、抑制物耐受和水解液验证，不代表已有工业化工艺。',
       'research',
       'Urano et al. 2019; DOI: 10.4236/aim.2019.91005'
FROM species s
WHERE s.slug = 'lizanozyma-spartinae-n8'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '宽 pH 条件下的酵母发酵候选筛选'
  );

COMMIT;
