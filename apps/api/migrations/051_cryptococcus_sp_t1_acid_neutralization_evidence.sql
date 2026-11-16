-- 从 Nagaoka et al. (2019) 补充 Cryptococcus sp. T1 的酸中和、固定化反应器和沸石协同处理证据。
-- 本轮只添加属级菌株 Cryptococcus sp. T1；不根据本文把 T1 擅自鉴定到具体种。
-- 结果来自人工酸性水和实验室反应器，不能直接外推为自然水体修复效果或环境释放许可。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Cryptococcaceae',
    'Cryptococcus', 'sp.',
    'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus sp.',
    'Nagaoka et al. 2019; NCBI Taxonomy 5206; DOI: 10.4236/aim.2019.91006'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus sp.'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'cryptococcus-sp-t1',
    'Cryptococcus sp.',
    'T1 酸中和酵母',
    t.id,
    'T1',
    'fungi',
    '日本秋田县田泽湖；论文将 T1 描述为从酸性环境分离的酸耐受、酸中和酵母',
    '待安全审核',
    FALSE,
    'Cryptococcus sp. T1 是从日本秋田县田泽湖分离的属级酸中和酵母。论文研究表明，T1 可在含氨基酸营养的人工酸性介质中分解氨基酸并释放 NH4+，从而提升介质 pH。以无机酸调至 pH 3.0 的硝酸、磷酸和硫酸介质均可被 T1 中和；有机酸的响应取决于酸种类和初始 pH。研究进一步构建了 T1 固定化海藻酸钙珠柱式反应器，并以沸石去除铵离子和铝离子：下游沸石使平均 NH4+ 浓度从 5.90 × 10^-3 g/L 降至 2.04 × 10^-3 g/L，去除约 65.4%；上游 45 g 沸石可帮助含 100 ppm 铝硫酸盐的人工酸性水维持接近中性的出水。该条目记录菌株级实验室生物修复证据，不代表已完成种级鉴定、自然水体修复或环境释放安全评价。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Tremellomycetes; Tremellales; Cryptococcaceae; Cryptococcus; Cryptococcus sp.'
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
SELECT s.id, v.alias_name, v.alias_type, 'Nagaoka et al. 2019; DOI: 10.4236/aim.2019.91006'
FROM species s
CROSS JOIN (VALUES
    ('Cryptococcus sp. T1', 'strain-name'),
    ('T1', 'strain'),
    ('acid-neutralizing yeast T1', 'functional-name'),
    ('酸中和酵母 T1', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'cryptococcus-sp-t1'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '属级菌株 Cryptococcus sp. T1 可在含 0.05% 酪蛋白氨基酸的人工酸性介质中通过氨基酸分解和 NH4+ 释放提高 pH。pH 3.0 的硝酸、磷酸和硫酸介质均可被中和；有机酸中柠檬酸 pH 3.0–4.0 条件在 3 d 内被中和，其他酸的中和能力随酸种类和初始 pH 变化。T1 固定化海藻酸钙珠柱结合沸石后，平均 NH4+ 浓度降低 65.4%，并能处理含 Al3+ 的人工酸性水。该结果属于人工介质和实验室反应器验证。',
       'high',
       'R2A 培养、人工酸性介质 pH 测试、海藻酸钙固定化、柱式反应器、沸石离子交换和 pH/NH4+ 测定；每项酸中和试验 3 次独立测量',
       '酸性水实验室处理、固定化微生物反应器和环境生物修复研究',
       87
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
WHERE s.slug = 'cryptococcus-sp-t1'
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
       'R2A 液体培养基：0.1% yeast extract、0.1% proteose peptone、0.1% casamino acid、0.03% K2HPO4、0.1% glucose、0.1% soluble starch、0.06% sodium pyruvate、0.005% MgSO4·7H2O；固体培养基额外加入 1.2% gellan gum',
       25, 25,
       3.0, 3.6,
       '摇瓶培养；反应器为固定化珠柱连续流动',
       '酸中和试验：R2A pH 3.0、25℃、48 h；人工酸性介质中和：25℃、72 h；反应器前培养：1 L R2A pH 3.6、25℃、48 h',
       '中和试验中，T1 在 30 mL pH 3.0 R2A 液体培养基中 25℃摇瓶培养 48 h，离心获得细胞并用 pH 3.0 生理盐水洗涤。洗涤细胞加入 10 mL、0.05%（w/v）酪蛋白氨基酸溶液，在 25℃摇瓶培养 72 h。反应器用 1 L pH 3.6 R2A 培养 48 h，细胞与生理盐水、海藻酸钠按 1:2:5（w/v/v）混合，滴入 1% CaCl2 形成约 5 mm 固定化珠。'
FROM species s
WHERE s.slug = 'cryptococcus-sp-t1'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'R2A 液体培养基：0.1% yeast extract、0.1% proteose peptone、0.1% casamino acid、0.03% K2HPO4、0.1% glucose、0.1% soluble starch、0.06% sodium pyruvate、0.005% MgSO4·7H2O；固体培养基额外加入 1.2% gellan gum'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '本文仅鉴定到 Cryptococcus 属级；项目按 NCBI Taxonomy 5206 的 Basidiomycota、Tremellomycetes、Tremellales、Cryptococcaceae、Cryptococcus 路径记录，种级名称留空。',
       '本文重点是酸中和功能和固定化反应器，未报告 T1 的完整菌落、细胞或分子鉴定特征；不据本文补写种级形态。',
       '酸耐受下限约为 pH 2.0；既往研究提示 T1 可在约 pH 2.6 的条件下中和介质。本文中 T1 通过氨基酸分解释放 NH4+ 提升 pH，且有机酸的非解离形式可能抑制低 pH 下的中和能力。',
       '从日本秋田县田泽湖分离；研究背景涉及上游温泉酸性水和玉川河酸性排水对湖泊生态的影响。本文实验主要使用人工酸性水，不等同于现场长期修复。',
       '适用于酸性水生物修复、酸中和酵母筛选、固定化细胞反应器和沸石离子交换协同设计研究；该菌株仅到属级，后续需要分子鉴定和更大尺度水质验证。',
       'Cryptococcus 属包含潜在机会致病成员，T1 在本文中未完成种级鉴定，也未提供正式生物安全等级、致病性、环境释放风险或饮用水标准验证。该条目不得直接用于开放环境投放或医疗/饮用水应用。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'cryptococcus-sp-t1'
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
    'Effect of Acid Species on Cryptococcus sp. T1 and Construction of Its Bioreactor System for Continuous Neutralization of Acidic Media',
    'Shintaro Nagaoka; Yuko Kajiwara; Sayaka Toyama; Masahiko Okai; Masami Ishida; Naoto Urano',
    'Advances in Microbiology',
    2019,
    '10.4236/aim.2019.91006',
    'https://www.scirp.org/journal/paperinformation?paperid=89934',
    '中文编辑摘要：研究评价从日本田泽湖分离的 Cryptococcus sp. T1 对多种无机酸和有机酸的中和能力，并改进固定化细胞生物反应器。pH 3.0 的硝酸、磷酸和硫酸介质可被 T1 中和；有机酸的结果取决于酸种类和初始 pH。研究用固定化海藻酸钙珠构建柱式反应器，并增加沸石反应器以去除 NH4+ 和 Al3+。下游沸石使平均 NH4+ 浓度由 5.90 × 10^-3 g/L 降至 2.04 × 10^-3 g/L，约去除 65.4%；上游 45 g 沸石可帮助含 100 ppm 铝硫酸盐的酸性水维持较高出水 pH。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2019.91006')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Nagaoka 等（2019）研究从日本秋田县田泽湖分离的 Cryptococcus sp. T1。T1 在 25℃、pH 3.0 的 R2A 中培养 48 h 后，加入 10 mL、0.05% 酪蛋白氨基酸人工酸性介质，在 25℃摇瓶培养 72 h。pH 3.0 的硝酸、磷酸和硫酸介质在第 1 天均升至约 7.0，第 3 天分别为 7.7、6.9 和 7.6；柠檬酸 pH 3.0–4.0 介质在 3 d 内均被中和。醋酸 pH 4.0/4.5、甲酸 pH 4.0、乳酸 pH 3.5/4.0、丙酸 pH 4.5/5.0 可被中和，但更低 pH 或其他组合不一定有效。T1 细胞与海藻酸钠按 1:2:5 混合并滴入 1% CaCl2 形成约 5 mm 固定化珠，装入 50 cm × 1.5 cm 柱，25℃、22 mL/h 处理 pH 3.6 的 0.05% 酪蛋白氨基酸酸性水。无沸石时出水平均 pH 6.58，加入下游沸石后平均 pH 6.97；NH4+ 平均浓度由 5.90 × 10^-3 g/L 降至 2.04 × 10^-3 g/L，去除约 65.4%。对含 100 ppm 铝硫酸盐的 pH 3.6 酸性水，上游 45 g 沸石时平均出水 pH 6.77，无沸石为 4.07。该证据支持 T1 属级菌株的人工酸性水中和和固定化反应器研究，不代表自然水体修复或环境释放安全。',
       'high',
       87
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2019.91006')
WHERE s.slug = 'cryptococcus-sp-t1'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '环境生物修复与水处理',
       'Cryptococcus sp. T1 固定化细胞柱中和人工酸性水',
       '酸性排水中的低 pH、铵离子和铝离子会共同影响水体生态，并可能抑制微生物中和过程，需要将酸中和与离子去除组合起来。',
       '将 T1 细胞固定于海藻酸钙珠并装入柱式反应器，以 22 mL/h 处理 pH 3.6 的含酪蛋白氨基酸人工酸性水；在下游或上游增加不同质量的沸石柱，分别降低 NH4+ 或 Al3+ 干扰。',
       '下游沸石使平均 NH4+ 浓度下降约 65.4%，上游 45 g 沸石使含 100 ppm 铝硫酸盐的人工酸性水平均出水 pH 达 6.77。该方案仍是实验室尺度，需进一步开展菌株鉴定、毒理和现场水质验证。',
       'research',
       'Nagaoka et al. 2019; DOI: 10.4236/aim.2019.91006'
FROM species s
WHERE s.slug = 'cryptococcus-sp-t1'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Cryptococcus sp. T1 固定化细胞柱中和人工酸性水'
  );

COMMIT;
