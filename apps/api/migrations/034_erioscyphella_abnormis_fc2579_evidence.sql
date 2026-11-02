-- 从 Hama et al. (2026) 补充 Erioscyphella abnormis FC-2579 的真菌资源、培养和次生代谢物证据。
-- 论文未给出正式生物安全等级；记录保持为 draft，并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Leotiomycetes', 'Helotiales', 'Lachnaceae',
    'Erioscyphella', 'abnormis',
    'Fungi; Ascomycota; Leotiomycetes; Helotiales; Lachnaceae; Erioscyphella; Erioscyphella abnormis',
    'Species Fungorum / NZOR; DOI: 10.4236/aim.2026.164009'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Leotiomycetes; Helotiales; Lachnaceae; Erioscyphella; Erioscyphella abnormis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'erioscyphella-abnormis',
    'Erioscyphella abnormis',
    NULL,
    t.id,
    'FC-2579',
    'fungi',
    '日本神奈川县小田原市 Iryuda 的腐朽木；实验使用日本真菌分离株',
    '待安全审核',
    FALSE,
    'Erioscyphella abnormis FC-2579 是来自腐朽木的子囊菌分离株。该菌株在固态米培养中产生多种次生代谢物，其中包括两种新型 lachnochromonin 衍生物；部分分离化合物对 HepG2 和 HL-60 细胞显示选择性体外细胞毒性。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Leotiomycetes; Helotiales; Lachnaceae; Erioscyphella; Erioscyphella abnormis'
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = EXCLUDED.chinese_name,
    taxonomy_id = EXCLUDED.taxonomy_id,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, 'FC-2579', 'strain', 'Hama et al. 2026; DOI: 10.4236/aim.2026.164009'
FROM species s
WHERE s.slug = 'erioscyphella-abnormis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND a.alias_name = 'FC-2579'
  );

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '活性次生代谢物',
    'bioactive-secondary-metabolite',
    '产生经化学分离和生物活性实验支持的次生代谢物；具体活性、机制和安全性必须落实到菌株与化合物层面。',
    80
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 FC-2579 在固态米培养中产生可分离的次生代谢物；其中化合物 1、2、4 对 HepG2 和 HL-60 细胞表现出选择性体外细胞毒性，化合物 7 对 HL-60 具有较弱活性。',
       'medium',
       '化合物分离与结构鉴定、MTT 细胞毒性试验、HPLC 比较分析',
       '受控固态发酵和天然产物筛选环境',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
WHERE s.slug = 'erioscyphella-abnormis'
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
       'PDA 预培养；固态米培养基（100 g 灭菌白米 + 100 mL 无菌水）',
       25, 25,
       '未明确（静置培养）',
       '3 周（21 d）',
       '菌株先在 PDA 上生长，再接种至 500 mL Roux 瓶中的固态米培养基，25℃静置培养 3 周。FC-2579 约 8 L 总培养物获得约 8.24 g 粗甲醇提取物。论文来源：Hama et al. 2026，DOI: 10.4236/aim.2026.164009。'
FROM species s
WHERE s.slug = 'erioscyphella-abnormis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'PDA 预培养；固态米培养基（100 g 灭菌白米 + 100 mL 无菌水）'
        AND c.temperature_min = 25
        AND c.temperature_max = 25
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Leotiomycetes、柔膜菌目（Helotiales）、Lachnaceae、Erioscyphella 属。该物种的规范学名和历史异名应以真菌分类数据库为准。',
       '本文重点为化学和细胞活性研究，未报告 FC-2579 的独立形态学测定；不能据本文推断其形态鉴定特征。',
       '先在 PDA 上预培养，再在固态米培养基中 25℃静置 21 d；可产生多种可提取次生代谢物。',
       '菌株 FC-2579 采自日本神奈川县小田原市 Iryuda 的腐朽木；同文还比较了 6 株 Erioscyphella 与 6 株 Lachnum。',
       '适用于真菌天然产物发现、次生代谢物筛选、细胞毒性评价和化学分类学研究。',
       '论文未给出正式生物安全等级；部分化合物具有体外细胞毒性，且提取物和纯化合物的职业暴露风险未在本文评估，因此保持待安全审核。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=2340722',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'erioscyphella-abnormis'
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
    'Cytotoxic Substances Produced by Erioscyphella abnormis Strain FC-2579',
    'Yuta Hama; Daigo Wakana; Yuji Doi; Hisashi Takeda; Nobutomo Ikarashi; Satoshi Kitaoka; Fumiaki Sato; Hiyori Itagaki; Tsuyoshi Hosoya; Tomoo Hosoe',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.164009',
    'https://doi.org/10.4236/aim.2026.164009',
    '中文编辑摘要：研究对来自日本腐朽木的 Erioscyphella abnormis FC-2579 进行化学和细胞活性分析。在固态米培养物中分离得到两种新型 lachnochromonin 衍生物和五种已知化合物。化合物 1、2、4 对 HepG2 和 HL-60 细胞表现出浓度依赖性细胞毒性，化合物 7 对 HL-60 具有较弱活性，而所有测试化合物对 PANC-1 均未显示显著活性。HPLC 比较显示，辛酸在 6 株 Erioscyphella 中均可检测到，但在 6 株 Lachnum 中均未检测到，提示其在当前培养条件下可能具有属级化学分类学标记价值。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2026.164009')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Hama 等（2026）从 Erioscyphella abnormis FC-2579 的固态米培养物中分离出 7 种化合物：(+)-lachnochromonin D（1，4.4 mg）、(+)-lachnochromonin G（2，4.2 mg）、辛酸（3，3.9 mg）、lachnochromonin C（4，5.6 mg）、lignicol（5，3.4 mg）、6,8-dihydroxy-3,5-dimethyl-1H-2-benzopyran-1-one（6，3.6 mg）和 6-demethylkigelin（7，4.5 mg）。MTT 试验中，化合物 1、2、4 对 HepG2 的 IC50 分别为 12.5（10.2–14.8）、94.2（82.6–105.8）和 99.1（88.3–112.5）μM；对 HL-60 的 IC50 分别为 88.4（75.1–102.3）、98.1（85.4–110.8）和 96.5（84.2–108.8）μM。化合物 7 对 HL-60 的 IC50 为 97.4（86.5–109.2）μM；化合物 6 在测试范围内无显著活性。所有测试化合物对 PANC-1 的 IC50 均 >100 μM。该证据支持菌株级活性次生代谢物记录，但不等同于临床抗肿瘤疗效或人体安全性。',
       'medium',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.164009')
WHERE s.slug = 'erioscyphella-abnormis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, literature_id, conclusion, evidence_level, evidence_score
)
SELECT s.id, l.id,
       'Hama 等（2026）在相同固态米培养和 HPLC 条件下比较 6 株 Erioscyphella 与 6 株 Lachnum。辛酸峰在 6 株 Erioscyphella 的培养提取物中均可检测到，而在 6 株 Lachnum 提取物中均未检测到；空白米培养基和溶剂对照也未检测到该峰。该结果提示辛酸在当前培养条件（25℃、21 d、固态米培养）下可能作为 Erioscyphella 属的化学分类学标记，但其跨底物和跨培养条件的稳定性仍需验证。',
       'medium',
       80
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.164009')
WHERE s.slug = 'erioscyphella-abnormis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '天然产物与药物发现',
       'Erioscyphella abnormis FC-2579 次生代谢物筛选',
       '需要从木生真菌中发现可追溯、可分离并可进行细胞活性评价的天然小分子。',
       '采用 PDA 预培养、固态米培养、甲醇提取、乙酸乙酯分配、硅胶柱层析和 ODS-HPLC 分离，并用 MTT 试验评价化合物活性。',
       '获得 7 种化合物，其中 2 种为新型 lachnochromonin 衍生物；部分化合物对 HepG2 和 HL-60 显示选择性体外细胞毒性。机制、体内效果和安全性仍需进一步验证。',
       'research',
       'Hama et al. 2026; DOI: 10.4236/aim.2026.164009'
FROM species s
WHERE s.slug = 'erioscyphella-abnormis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Erioscyphella abnormis FC-2579 次生代谢物筛选'
  );

COMMIT;
