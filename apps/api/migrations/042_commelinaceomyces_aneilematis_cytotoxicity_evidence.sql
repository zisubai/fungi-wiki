-- 从 Kondo et al. (2026) 补充 Commelinaceomyces aneilematis MAFF246963 的分类、培养和细胞毒性次生代谢物证据。
-- 本轮只添加 C. aneilematis；论文中的 Villosiclava virens 仅作为比较对象，不重复写入项目。
-- 论文提示该菌可能产生对饲料动物有毒理学意义的代谢物，记录保持 draft 并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Clavicipitaceae',
    'Commelinaceomyces', 'aneilematis',
    'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Commelinaceomyces; Commelinaceomyces aneilematis',
    'Tanaka et al. 2020; Kondo et al. 2026; DOI: 10.4236/aim.2026.168018'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Commelinaceomyces; Commelinaceomyces aneilematis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'commelinaceomyces-aneilematis',
    'Commelinaceomyces aneilematis',
    NULL,
    t.id,
    'MAFF246963',
    'fungi',
    '日本分离的 Murdannia keisak（鸭跖草科杂草）植株；稻田及饲草污染相关环境',
    '待安全审核',
    FALSE,
    'Commelinaceomyces aneilematis（旧名 Ustilago aneilematis）是感染 Murdannia keisak 的植物病原真菌。菌株 MAFF246963 在 PDA 预培养后进行静态米培养，甲醇提取物的乙腈组分对多种人肿瘤细胞显示细胞毒性；从活性组分中分离得到 isochaetochromin B2、ustilaginoidin D 和一种新的异香豆素糖苷。论文提示其代谢物可能造成饲料动物毒理学风险，不能将该菌记录为安全饲料或药用菌。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Commelinaceomyces; Commelinaceomyces aneilematis'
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
SELECT s.id, v.alias_name, v.alias_type, 'Kondo et al. 2026; DOI: 10.4236/aim.2026.168018'
FROM species s
CROSS JOIN (VALUES
    ('Ustilago aneilematis', 'historical'),
    ('MAFF246963', 'strain')
) AS v(alias_name, alias_type)
WHERE s.slug = 'commelinaceomyces-aneilematis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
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
       '菌株 MAFF246963 在静态米培养中产生可分离的活性次生代谢物。isochaetochromin B2 和 ustilaginoidin D 对 PANC-1、HT-29 细胞显示体外细胞毒性；该记录用于天然产物和毒理学研究，不代表临床抗肿瘤疗效。',
       'medium',
       '菌株培养、溶剂分配、色谱分离、结构鉴定及 WST-1 细胞活性试验',
       '受控固态培养、天然产物筛选和毒理学评价环境',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
WHERE s.slug = 'commelinaceomyces-aneilematis'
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
       '马铃薯葡萄糖琼脂（PDA）预培养；静态米培养基（每瓶 150 g 米）',
       25, 25,
       '静态培养；未报告额外通气要求',
       'PDA 2 周；米培养 3 周',
       '菌株先在 PDA 上 25℃培养 2 周制备接种物。总米培养基 1800 g，分装至 12 个 Roux 瓶，每瓶 150 g 米，120℃预灭菌 20 min；每瓶接种约两个 1 cm² 菌落块，25℃静态培养 3 周。获得甲醇粗提取物 40.3 g，随后分配得到己烷 2.96 g、乙腈 2.33 g、1-BuOH 12.50 g 和水相 28.56 g。'
FROM species s
WHERE s.slug = 'commelinaceomyces-aneilematis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '马铃薯葡萄糖琼脂（PDA）预培养；静态米培养基（每瓶 150 g 米）'
        AND c.temperature_min = 25
        AND c.temperature_max = 25
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Sordariomycetes、肉座菌目（Hypocreales）、麦角菌科（Clavicipitaceae）、Commelinaceomyces 属。该菌此前被归为担子菌门 Ustilago aneilematis，后依据多位点分子系统发育被重分类。',
       '本文重点为化学和细胞活性研究，未报告 MAFF246963 的独立形态学测定；不能据本文推断其菌落或孢子形态特征。',
       '先在 PDA 上 25℃培养 2 周，再在静态米培养基中 25℃培养 3 周；甲醇提取物经乙酸乙酯、正己烷、乙腈和 1-BuOH/水分配，乙腈组分显示最强细胞毒性。',
       '植物病原真菌，寄主为 Murdannia keisak；该杂草可混入水稻饲草，因此产生活性或毒性次生代谢物具有潜在饲料链风险。',
       '适用于真菌化学分类学、天然产物发现、活性次生代谢物筛选和菌株级毒理学评价；可作为分子重分类与化学证据联用的研究对象。',
       '论文报道 isochaetochromin B2 和 ustilaginoidin D 对人肿瘤细胞的体外细胞毒性，并提示对饲料动物存在潜在毒理学风险；未提供人体或动物安全等级、环境释放风险或临床应用证据。该条目不得用于饲料、药物或生防用途推断。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'commelinaceomyces-aneilematis'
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
    'Phylogeny-Guided Chemical Investigation of the Reclassified Fungus Commelinaceomyces aneilematis Reveals Cytotoxic Secondary Metabolites',
    'Kotaro Kondo; Daigo Wakana; Yuji Doi; Hisashi Takeda; Satoshi Kitaoka; Fumiaki Sato; Nobutomo Ikarashi; Eiji Tanaka; Tomoo Hosoe',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.168018',
    'https://www.scirp.org/journal/paperinformation?paperid=153131',
    '中文编辑摘要：研究考察重分类子囊菌 Commelinaceomyces aneilematis MAFF246963 的细胞毒性和次生代谢物。菌株米培养物的甲醇提取物经溶剂分配后，乙腈组分对多种人肿瘤细胞，尤其是 HT-29，表现出明显细胞毒性。研究从活性组分中分离得到已知细胞毒性代谢物 isochaetochromin B2 和 ustilaginoidin D，以及一种新的异香豆素糖苷；前两者对 PANC-1 和 HT-29 具有细胞毒性，糖苷在 100 μM 以内无活性。研究还提示该菌产生的细胞毒性代谢物可能对混入水稻饲草的寄主杂草所关联的畜牧饲料造成潜在毒理学风险。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2026.168018')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Kondo 等（2026）研究了 Commelinaceomyces aneilematis MAFF246963。菌株先在 PDA 上 25℃培养 2 周，再在静态米培养基中 25℃培养 3 周；甲醇提取物经溶剂分配后，乙腈组分对 PANC-1、T98G、HT-29、HL-60 和 HepG2 细胞显示细胞毒性，其中对 HT-29 的作用尤其明显。活性组分中分离得到 isochaetochromin B2（1，9.7 mg）、ustilaginoidin D（2，4.2 mg）和新的异香豆素糖苷（3，12.0 mg）。化合物 1 对 PANC-1 和 HT-29 的 IC50 分别为 26.0 ± 0.4 和 33.4 ± 2.2 μM；化合物 2 的 IC50 分别为 12.0 ± 0.7 和 30.4 ± 0.4 μM；化合物 3 的 IC50 均大于 100 μM。该证据支持菌株级活性次生代谢物和潜在饲料毒理学风险记录，不代表临床抗肿瘤疗效或人体安全性。',
       'high',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.168018')
WHERE s.slug = 'commelinaceomyces-aneilematis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '天然产物与毒理学研究',
       'Commelinaceomyces aneilematis MAFF246963 活性次生代谢物筛选',
       '重分类真菌可能包含尚未识别的生物活性代谢物，同时其寄主杂草可能混入水稻饲草，需要建立菌株级化学和毒理学证据。',
       '采用 PDA 预培养、静态米培养、甲醇提取、溶剂分配、多级色谱分离和 WST-1 细胞活性试验，比较粗提物、溶剂组分及纯化合物的作用。',
       '分离得到 isochaetochromin B2、ustilaginoidin D 和一种新的异香豆素糖苷；前两种化合物对 PANC-1 和 HT-29 细胞显示体外细胞毒性。机制、体内暴露、饲料污染发生率和安全阈值仍需进一步研究。',
       'research',
       'Kondo et al. 2026; DOI: 10.4236/aim.2026.168018'
FROM species s
WHERE s.slug = 'commelinaceomyces-aneilematis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Commelinaceomyces aneilematis MAFF246963 活性次生代谢物筛选'
  );

COMMIT;
