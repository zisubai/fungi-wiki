-- 从 Higashira et al. (2025) 补充 Phialocephala scopiformis FC-1873 的真菌资源、培养和异香豆素活性证据。
-- 当前分类数据库将该物种列为 Mollisia scopiformis；论文中的 Phialocephala scopiformis 保留为项目主记录名，现行名作为别名。
-- 论文未给出正式生物安全等级；记录保持为 draft，并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Leotiomycetes', 'Helotiales', 'Mollisiaceae',
    'Mollisia', 'scopiformis',
    'Fungi; Ascomycota; Leotiomycetes; Helotiales; Mollisiaceae; Mollisia; Mollisia scopiformis',
    'NCBI Taxonomy 149040 / Species Fungorum; DOI: 10.4236/aim.2025.155020'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Leotiomycetes; Helotiales; Mollisiaceae; Mollisia; Mollisia scopiformis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'phialocephala-scopiformis',
    'Phialocephala scopiformis',
    NULL,
    t.id,
    'FC-1873',
    'fungi',
    '日本群马县 Mt. Kasho 的 Viburnum sp. 腐朽木；从新鲜子囊盘释放的子囊孢子中分离',
    '待安全审核',
    FALSE,
    'Phialocephala scopiformis FC-1873 是来自腐朽木的子囊菌分离株，现行分类名为 Mollisia scopiformis。该菌株在固态米培养中产生 3 种新型异香豆素衍生物和 2 种已知化合物；其中化合物 1 和 4 对 HL-60 显示弱体外细胞毒性，并在 HaCaT 角质形成细胞中显示 120%–150% 的细胞增殖读数。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Leotiomycetes; Helotiales; Mollisiaceae; Mollisia; Mollisia scopiformis'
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
SELECT s.id, 'Mollisia scopiformis', 'current_name', 'NCBI Taxonomy 149040 / Species Fungorum; accessed for DOI: 10.4236/aim.2025.155020'
FROM species s
WHERE s.slug = 'phialocephala-scopiformis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower('Mollisia scopiformis')
  );

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, 'FC-1873', 'strain', 'Higashira et al. 2025; DOI: 10.4236/aim.2025.155020'
FROM species s
WHERE s.slug = 'phialocephala-scopiformis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower('FC-1873')
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 FC-1873 在固态米培养中产生可分离的异香豆素类次生代谢物；化合物 1 和 4 对 HL-60 显示弱体外细胞毒性，并在 HaCaT 细胞中显示细胞增殖读数升高。',
       'medium',
       '化合物分离与光谱鉴定、WST-1 细胞实验、Dunnett 多重比较和 Student t 检验',
       '受控固态发酵、天然产物筛选和皮肤细胞研究环境',
       82
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
WHERE s.slug = 'phialocephala-scopiformis'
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
       '固态抛光米培养基（每个 Roux 瓶 100 g 抛光米 + 105 g 纯化水）',
       25, 25,
       '未明确',
       '3 周（21 d）',
       '培养基经 121℃高压灭菌 20 min；菌丝从 PDA 菌落切取后接种到 10 个 Roux 瓶，25℃培养 3 周。每瓶加入 500 mL 甲醇过夜提取，重复两次，总甲醇提取物 17.42 g。论文来源：Higashira et al. 2025，DOI: 10.4236/aim.2025.155020。'
FROM species s
WHERE s.slug = 'phialocephala-scopiformis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '固态抛光米培养基（每个 Roux 瓶 100 g 抛光米 + 105 g 纯化水）'
        AND c.temperature_min = 25
        AND c.temperature_max = 25
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Leotiomycetes、柔膜菌目（Helotiales）、Mollisiaceae。本文使用 Phialocephala scopiformis；NCBI 和 Species Fungorum 当前记录为 Mollisia scopiformis。',
       '论文描述其可在腐朽木上形成直径约 1–3 mm 的小型盘状子囊盘；本条目的菌株实验重点为化学成分和细胞活性。',
       '从 PDA 菌落获得菌丝，接种固态抛光米培养基，25℃培养 3 周；可产生异香豆素类次生代谢物。',
       'FC-1873 采自日本群马县 Mt. Kasho 的 Viburnum sp. 腐朽木；该类群也被报道为针叶植物内生真菌和腐生真菌。',
       '适用于真菌天然产物发现、异香豆素化合物筛选、体外细胞毒性评价和皮肤细胞增殖研究。',
       '论文未给出正式生物安全等级、病原性或职业暴露评估；研究涉及具有体外细胞活性的化合物，因此保持待安全审核。HaCaT 细胞增殖结果不等同于皮肤修复或临床美容效果。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=149040',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'phialocephala-scopiformis'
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
    'Cytotoxic and Cell Proliferation Activities of Isocoumarin Derivatives Isolated from Phialocephala scopiformis FC-1873',
    'Yuji Higashira; Daigo Wakana; Yuji Doi; Hisashi Takeda; Nobutomo Ikarashi; Satoshi Kitaoka; Fumiaki Sato; Hiyori Itagaki; Tsuyoshi Hosoya; Tomoo Hosoe',
    'Advances in Microbiology',
    2025,
    '10.4236/aim.2025.155020',
    'https://doi.org/10.4236/aim.2025.155020',
    '中文编辑摘要：研究从日本群马县腐朽木来源的 Phialocephala scopiformis FC-1873 中分离出 3 种新型异香豆素衍生物（(+)-phaeosphaerin A、(+)-phaeosphaerin B 和 (S)-6-demethylkigelin）以及 2 种已知化合物 lignicol 和 6,8-dihydroxy-3,5-dimethyl-1H-2-benzopyran-1-one。化合物 1 和 4 对 HL-60、PANC-1、HepG2、HT-29 和 T98G 进行了 WST-1 细胞毒性评价，并在 HaCaT 角质形成细胞中评价细胞增殖作用。结果显示，化合物 1 和 4 仅对 HL-60 表现出弱细胞毒性，同时在 0.78–6.25 μM 范围内使 HaCaT 细胞增殖读数升高至约 120%–150%。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2025.155020')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Higashira 等（2025）从 Phialocephala scopiformis FC-1873 的固态米培养物中分离出 5 种异香豆素类化合物：(+)-phaeosphaerin A（1，18.8 mg）、(+)-phaeosphaerin B（2，5.3 mg）、(S)-6-demethylkigelin（3，2.1 mg）、lignicol（4，15.2 mg）和 6,8-dihydroxy-3,5-dimethyl-1H-2-benzopyran-1-one（5，8.6 mg）。WST-1 试验对化合物 1 和 4 进行 3.125、6.25、12.5、25 和 50 μM 处理；在 HL-60、PANC-1、HepG2、HT-29 和 T98G 中，1 和 4 仅对 HL-60 显示弱细胞毒性。HaCaT 细胞在 0.78、1.56、3.125 和 6.25 μM 化合物 1 或 4 处理下，细胞增殖读数约为对照的 120%–150%。该证据支持菌株级活性次生代谢物记录，但不等同于临床抗肿瘤、皮肤修复或人体安全性结论。',
       'medium',
       82
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2025.155020')
WHERE s.slug = 'phialocephala-scopiformis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '天然产物与皮肤细胞研究',
       'Phialocephala scopiformis FC-1873 异香豆素类次生代谢物筛选',
       '需要从木生或内生真菌中发现可追溯、可分离并可进行细胞活性评价的天然小分子。',
       '采用 PDA 菌丝接种、固态米培养、甲醇提取、乙酸乙酯和 1-丁醇分配、LH-20/MPLC/HPLC 分离，并用 WST-1 评价癌细胞毒性和 HaCaT 细胞增殖。',
       '获得 3 种新型异香豆素衍生物和 2 种已知化合物；化合物 1 和 4 对 HL-60 显示弱体外细胞毒性，并在 HaCaT 细胞中产生约 120%–150% 的增殖读数。增殖机制、体内效果和安全性仍需进一步验证。',
       'research',
       'Higashira et al. 2025; DOI: 10.4236/aim.2025.155020'
FROM species s
WHERE s.slug = 'phialocephala-scopiformis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Phialocephala scopiformis FC-1873 异香豆素类次生代谢物筛选'
  );

COMMIT;
