-- 从 Chioza & Ohga (2014) 补充 Samsoniella hepiali（论文名 Paecilomyces hepiali，蝙蝠蛾拟青霉）KUMB108 的化学成分和体外活性证据。
-- 本轮只添加 S. hepiali；Ophiocordyceps sinensis 与 Lentinula edodes 仅为论文比较对象，不重复写入。
-- 论文中的抗血小板、IL-8、抗诱变、黑色素和皮肤纹理结果来自热水提取物体外或小规模人体皮肤复制模型，不能外推为临床疗效。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '活性次生代谢物',
    'bioactive-secondary-metabolite',
    '产生经化学成分或生物活性实验支持的次生代谢物或提取物活性；具体活性、机制和安全性必须落实到菌株与实验条件。',
    80
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Cordycipitaceae',
    'Samsoniella', 'hepiali',
    'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Samsoniella; Samsoniella hepiali',
    'Chioza & Ohga 2014; Wang et al. 2020; DOI: 10.4236/aim.2014.412093; NCBI Taxonomy 797268'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Samsoniella; Samsoniella hepiali'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'samsoniella-hepiali',
    'Samsoniella hepiali',
    '蝙蝠蛾拟青霉',
    t.id,
    'KUMB108',
    'fungi',
    'Kyushu University mushroom culture bank；论文使用其培养子实体进行成分和热水提取物实验',
    '待安全审核',
    FALSE,
    'Samsoniella hepiali（论文名 Paecilomyces hepiali）是隶属麦角菌科的子囊菌。Chioza 和 Ohga（2014）使用 Kyushu University 菌种库 KUMB108，在含糙米、葡萄糖、蔗糖、蛋白胨和玉米浆的基质上获得培养子实体，并比较其与野生 Ophiocordyceps sinensis 的化学成分和热水提取物活性。P. hepiali 的七种必需氨基酸总量为 8580 mg/100 g，六种膳食元素总量为 3135 mg/100 g，蛋白质为 36,700 mg/100 g；热水提取物在血小板聚集、TNF-α 诱导的 IL-8 基因表达、IQ 抗诱变、B16 黑色素和皮肤纹理模型中显示体外或小规模实验活性。该条目记录菌株级研究证据，不代表药品、保健食品或临床疗效结论。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Samsoniella; Samsoniella hepiali'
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
SELECT s.id, v.alias_name, v.alias_type, 'Chioza & Ohga 2014; Wang et al. 2020; DOI: 10.4236/aim.2014.412093'
FROM species s
CROSS JOIN (VALUES
    ('Paecilomyces hepiali', 'literature-name'),
    ('Paecilomyces hepiali Chen', 'literature-name'),
    ('KUMB108', 'strain'),
    ('蝙蝠蛾拟青霉', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'samsoniella-hepiali'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 KUMB108 的培养子实体热水提取物在多种体外或小规模人体皮肤复制模型中显示活性：抑制人血小板聚集、抑制 TNF-α 诱导的人皮肤成纤维细胞 IL-8 基因表达、抑制 Salmonella typhimurium TA98/IQ 体系的诱变、降低 B16 黑色素细胞黑色素生成，并改善皮肤粗糙度评分。结果主要来自 n=5 的实验或重复，未鉴定导致活性的具体化合物，也不代表临床疗效。',
       'medium',
       '培养子实体制备、80℃热水提取、血小板聚集试验、TaqMan qPCR、TA98/IQ 抗诱变试验、B16 黑色素测定和皮肤复制法；ANOVA/Tukey，p<0.05',
       '受控培养、天然产物筛选和体外功能评价环境',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
WHERE s.slug = 'samsoniella-hepiali'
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
       '糙米基质：40 g brown rice + 0.325 g glucose + 0.65 g sucrose + 2 g peptone + 65 mL corn steep liquor',
       NULL, NULL,
       '论文未报告额外通气要求',
       '论文未报告培养时间和温度',
       'KUMB108 来自 Kyushu University mushroom culture bank。论文说明用上述基质生产 P. hepiali 培养子实体；干燥样品研磨至 16 目，按 1:10（样品:水）加入热水，80℃提取 1 h。论文未给出培养温度、培养周期、接种量或放大参数，因此不补写具体生产工艺。'
FROM species s
WHERE s.slug = 'samsoniella-hepiali'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '糙米基质：40 g brown rice + 0.325 g glucose + 0.65 g sucrose + 2 g peptone + 65 mL corn steep liquor'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Sordariomycetes、肉座菌目（Hypocreales）、麦角菌科（Cordycipitaceae）、Samsoniella 属；本文原称 Paecilomyces hepiali，当前分类资料将其置于 Samsoniella。',
       '本文重点是培养子实体、化学成分和提取物活性，未报告可用于本项目的独立菌落、分生孢子或子实体形态测量；不据本文补写详细形态特征。',
       'KUMB108 可在糙米等复合基质上形成培养子实体。干燥粉末热水提取物在血小板、成纤维细胞、TA98、B16 黑色素和皮肤复制模型中显示不同程度的活性；活性成分未被本研究确定。',
       '研究材料为培养子实体；比较材料为来自中国西藏的野生 Ophiocordyceps sinensis。该条目不把比较物种的野外生态或传统用途归入 S. hepiali。',
       '适用于菌株级化学成分比较、食药用真菌天然产物筛选、抗血小板/炎症相关体外模型和真菌提取物研究；当前证据仍是研究级，不足以支持药品或保健品功效声明。',
       '论文涉及传统药用和化妆品相关活性，但未提供本菌株的正式生物安全等级、人体长期安全性、药品批准或临床有效性。热水提取物的体外活性不能等同于人体治疗效果；具体应用前需核实菌株鉴定、代谢物、污染控制和法规状态。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'samsoniella-hepiali'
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
    'A Comparative Study on Chemical Composition and Pharmacological Effects of Paecilomyces hepiali and Wild Ophiocordyceps sinensis',
    'Alfred Chioza; Shoji Ohga',
    'Advances in Microbiology',
    2014,
    '10.4236/aim.2014.412093',
    'https://www.scirp.org/journal/paperinformation?paperid=50113',
    '中文编辑摘要：研究比较野生 Ophiocordyceps sinensis 与培养的 Paecilomyces hepiali KUMB108 的化学成分和热水提取物活性。P. hepiali 七种必需氨基酸总量为 8580 mg/100 g，六种膳食元素总量为 3135 mg/100 g，蛋白质含量为 36,700 mg/100 g；B1、B2、B6 和 E 四种维生素总量相近。P. hepiali 热水提取物在人体血小板聚集、TNF-α 诱导的 IL-8 基因表达、TA98/IQ 抗诱变、B16 黑色素和人皮肤纹理模型中显示活性，其中多项指标高于野生 O. sinensis。研究结果来自体外或小规模实验，不能直接外推为临床疗效。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2014.412093')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Chioza 和 Ohga（2014）研究了菌株 KUMB108（论文名 Paecilomyces hepiali）的培养子实体。其基质为 40 g 糙米、0.325 g 葡萄糖、0.65 g 蔗糖、2 g 蛋白胨和 65 mL 玉米浆；干燥样品研磨至 16 目后，以 10 倍体积热水在 80℃提取 1 h。P. hepiali 七种必需氨基酸（亮氨酸、赖氨酸、蛋氨酸、苯丙氨酸、色氨酸、酪氨酸和缬氨酸）总量为 8580 mg/100 g；六种膳食元素（钾、镁、锌、铜、锰和硒）总量为 3135 mg/100 g；蛋白质为 36,700 mg/100 g（36.7%），β-葡聚糖为 18,800 mg/100 g，麦角固醇为 884 mg/100 g，甘露醇为 12,980 mg/100 g。热水提取物抑制人血小板聚集、TNF-α 诱导的成纤维细胞 IL-8 基因表达、TA98/IQ 抗诱变体系和 B16 黑色素生成，并在皮肤复制法中改善粗糙度评分；多项结果高于野生 O. sinensis。研究未确定活性成分，主要数据为体外或小规模模型，故该证据支持研究级活性次生代谢物标签，不支持临床疗效或安全性声明。',
       'medium',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'bioactive-secondary-metabolite'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2014.412093')
WHERE s.slug = 'samsoniella-hepiali'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '天然产物与功能真菌研究',
       'Samsoniella hepiali KUMB108 培养子实体热水提取物筛选',
       '菌株级化学成分和提取物功能需要在明确培养材料、提取条件和体外模型下进行记录，避免将传统用途或比较物种结果直接外推为产品功效。',
       '使用 KUMB108 在糙米复合基质上形成培养子实体，干燥研磨后按 80℃、1 h、10 倍水量制备热水提取物，并通过成分分析、血小板聚集、IL-8 qPCR、TA98/IQ 抗诱变、B16 黑色素和皮肤复制方法进行评价。',
       'P. hepiali 的七种必需氨基酸总量、六种膳食元素总量和蛋白质含量高于论文中的野生 O. sinensis；提取物在多项体外或小规模模型中显示活性。但活性化合物、作用机制、体内暴露和长期安全性未明确，当前成熟度为研究阶段。',
       'research',
       'Chioza & Ohga 2014; DOI: 10.4236/aim.2014.412093'
FROM species s
WHERE s.slug = 'samsoniella-hepiali'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Samsoniella hepiali KUMB108 培养子实体热水提取物筛选'
  );

COMMIT;
