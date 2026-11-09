-- 从 Alves et al. (2016) 补充内生真菌 Muscodor sp. UBSX 的植酸酶生产证据。
-- 论文将该菌鉴定到属级，GenBank 序列号为 KJ425599；不擅自补写为具体物种。
-- 论文未给出正式生物安全等级，条目保持 draft 并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae',
    'Muscodor', 'sp.',
    'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Muscodor; Muscodor sp.',
    'Alves et al. 2016; DOI: 10.4236/aim.2016.61003; GenBank KJ425599'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Muscodor; Muscodor sp.'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'muscodor-sp',
    'Muscodor sp.',
    NULL,
    t.id,
    'UBSX',
    'fungi',
    '咖啡植株地上部内生真菌；论文实验菌株 UBSX，来源于巴西 BIOGEN 菌种保藏体系',
    '待安全审核',
    FALSE,
    'Muscodor sp. UBSX 是从候选真菌中筛选出的高产植酸酶内生真菌。论文使用 ITS 区域进行属级分子鉴定，GenBank 序列号为 KJ425599。菌株在含植酸培养基上的酶指数为 4.41；在液体发酵中，以小麦麸皮为附加碳源、初始 pH 5.0、30℃、125 rpm 培养 144 h 时，比酶活达到 26.51 U/mg，比初始条件提高 11.32 倍。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Muscodor; Muscodor sp.'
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
SELECT s.id, v.alias_name, 'strain', 'Alves et al. 2016; DOI: 10.4236/aim.2016.61003'
FROM species s
CROSS JOIN (VALUES ('UBSX'), ('KJ425599')) AS v(alias_name)
WHERE s.slug = 'muscodor-sp'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 UBSX 可分泌植酸酶。含植酸筛选平板上的酶指数为 4.41；液体发酵优化后比植酸酶活达到 26.51 U/mg 蛋白，较优化前的 2.34 U/mg 提高 11.32 倍。',
       'medium',
       '含植酸平板透明水解圈和酶指数筛选；液体发酵、无细胞滤液、透析、比色法测定无机磷释放；实验均设置失活酶对照并进行三次重复',
       '动物饲料酶、植酸降解和环境生物技术的受控研究环境',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
WHERE s.slug = 'muscodor-sp'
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
       '含小麦麸皮的液体发酵培养基；PDA 复苏和含植酸筛选平板',
       30, 30,
       5.0, 5.0,
       '未明确（摇床液体发酵）',
       '优化条件 144 h；筛选平板 7 d',
       '液体发酵在 250 mL 三角瓶中进行，基础培养基含酵母提取物 3 g/L、NaNO3 3 g/L、MgSO4·7H2O 0.5 g/L、KCl 0.5 g/L、FeSO4 0.12 g/L、CaCl2 0.66 g/L、ZnSO4 0.17 g/L，附加碳源 5 g/L；培养基 pH 5.5 后于 120℃、1.5 atm 灭菌 20 min，每瓶接种 3 个约 8 mm 菌丝块。研究比较了小麦麸皮、大豆、甘蔗渣、燕麦、玉米淀粉和黑麦粉；小麦麸皮产酶最高。优化参数为初始 pH 5.0、30℃、125 rpm、144 h。'
FROM species s
WHERE s.slug = 'muscodor-sp'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '含小麦麸皮的液体发酵培养基；PDA 复苏和含植酸筛选平板'
        AND c.temperature_min = 30
        AND c.temperature_max = 30
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Sordariomycetes、炭角菌目（Xylariales）、炭角菌科（Xylariaceae）、Muscodor 属；本文仅鉴定到 Muscodor sp.，GenBank 序列号 KJ425599。',
       '论文将 UBSX 描述为不产孢的无性内生真菌，菌丝可见缠绕、绳状和近直角分枝；在多数培养基上菌丝呈白色、贴伏。',
       '可在含植酸筛选平板上形成透明水解圈并分泌胞外植酸酶。小麦麸皮是比较的附加碳源中效果最佳；酶在 pH 5.0 和 40℃下相对稳定，在 50℃和 60℃下半衰期分别约 10 min 和 1.5 min。',
       '论文将 UBSX 作为咖啡植株地上部来源的内生真菌进行研究；实验在巴西联邦拉夫拉斯大学和圣保罗大学实验室完成。',
       '适用于植酸酶筛选、低成本农业副产物发酵、动物饲料酶研究和植酸降解过程开发。',
       '论文未给出正式生物安全等级、人体或动物暴露风险、非靶标生态影响及工业放大验证。酶活和稳定性数据来自体外粗酶/部分纯化提取物，不应直接外推为饲料添加剂有效性或安全性结论。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'muscodor-sp'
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
    'Production and Partial Characterization of an Extracellular Phytase Produced by Muscodor sp. under Submerged Fermentation',
    'Natálie Martins Alves; Luis Henrique Souza Guimarães; Roberta Hilsdorf Piccoli; Patrícia Gomes Cardoso',
    'Advances in Microbiology',
    2016,
    '10.4236/aim.2016.61003',
    'https://www.scirp.org/journal/paperinformation?paperid=62944',
    '中文编辑摘要：研究从巴西卡廷加洞穴来源的丝状真菌和咖啡植株地上部内生真菌中筛选植酸酶生产菌。共 47 株真菌表现出植酸酶产生能力；其中 Penicillium minioluteum CF279 和 Muscodor sp. UBSX 的酶指数较高，分别为 2.41 和 4.41。研究进一步对 Muscodor sp. UBSX 进行液体发酵优化：以小麦麸皮为附加碳源、初始 pH 5.0、30℃、125 rpm 培养 144 h 时，植酸酶比活达到 26.51 U/mg 蛋白，较初始条件的 2.34 U/mg 提高 11.32 倍。酶在 pH 5.0 和 40℃下稳定；在 50℃和 60℃下半衰期分别为约 10 min 和 1.5 min。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2016.61003')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Alves 等（2016）从 100 株巴西卡廷加洞穴丝状真菌和 12 株咖啡植株内生真菌中筛选植酸酶生产菌。47 株在含植酸培养基上形成透明水解圈；其中 Muscodor sp. UBSX 的酶指数为 4.41，超过 Penicillium minioluteum CF279 的 2.41。UBSX 通过 ITS 区域进行分子鉴定，序列提交 GenBank，登录号为 KJ425599。液体发酵中，小麦麸皮、黑麦粉、甘蔗渣、大豆、燕麦和玉米淀粉的植酸酶比活分别为 4.10、2.60、2.30、1.50、1.30 和 1.10 U/mg 蛋白。优化条件为 30℃、初始 pH 5.0、125 rpm、144 h，最高比活 26.51 U/mg；优化前为 2.34 U/mg，提高 11.32 倍。植酸酶活性定义为每分钟释放 1 μmol 无机磷的酶量；试验使用失活酶对照并进行三次重复。该证据支持 UBSX 的体外产酶和培养优化记录，不等同于饲料产品功效或安全性验证。',
       'medium',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2016.61003')
WHERE s.slug = 'muscodor-sp'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '农业生物技术与饲料酶研发',
       'Muscodor sp. UBSX 低成本植酸酶发酵生产',
       '植物性饲料中的植酸会降低磷及二价矿物质的可利用性，需要寻找可用农业副产物培养的微生物植酸酶来源。',
       '先在含植酸平板上筛选透明水解圈，再以小麦麸皮等低成本附加碳源开展液体发酵，并优化初始 pH、温度、摇床转速和培养时间。',
       'UBSX 的酶指数为 4.41；小麦麸皮培养的比活为 4.10 U/mg。优化至 30℃、pH 5.0、125 rpm、144 h 后，比活达到 26.51 U/mg，比优化前提高 11.32 倍。',
       'research',
       'Alves et al. 2016; DOI: 10.4236/aim.2016.61003'
FROM species s
WHERE s.slug = 'muscodor-sp'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Muscodor sp. UBSX 低成本植酸酶发酵生产'
  );

COMMIT;
