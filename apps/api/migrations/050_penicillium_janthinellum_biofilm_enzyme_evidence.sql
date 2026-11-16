-- 从 Nagraj & Gokhale (2018) 补充 Penicillium janthinellum 突变株 EU2D-21/NCIM 1368 的液体发酵产酶和细菌生物膜去除证据。
-- 本轮只添加 P. janthinellum；E. coli、S. enterica、P. aeruginosa 和 S. aureus 仅作为生物膜实验对象，不重复写入。
-- 结果来自粗酶液体外试验，不代表临床抗感染疗效或已验证的医疗产品。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae',
    'Penicillium', 'janthinellum',
    'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium janthinellum',
    'Nagraj & Gokhale 2018; NCBI Taxonomy 5079; DOI: 10.4236/aim.2018.89046'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium janthinellum'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'penicillium-janthinellum-eu2d-21',
    'Penicillium janthinellum',
    '紫色青霉',
    t.id,
    'EU2D-21; NCIM 1368',
    'fungi',
    'CSIR-National Chemical Laboratory, Pune, India；论文研究使用实验室分离的突变株 EU2D-21',
    '待安全审核',
    FALSE,
    'Penicillium janthinellum 突变株 EU2D-21（NCIM 1368）在含纤维素粉和麦麸的液体发酵培养基中产生胞外纤维素酶、α-淀粉酶和蛋白酶。论文表 1 报告粗酶液比活分别为 2.85、3.08 和 3.46 IU/mg；摘要中对应数值为 2.61、3.04 和 3.39 IU/mg，项目保留这一原文数值差异。粗酶液在 50℃、1 h 条件下对实验室菌株形成的 Escherichia coli、Salmonella enterica、Pseudomonas aeruginosa 和 Staphylococcus aureus 生物膜显示 79.72%–88.76% 的结晶紫法去除率，并经扫描电镜观察到结构破坏。该条目记录发酵产酶和体外生物膜去除证据，不等同于临床抗生物膜治疗效果。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium janthinellum'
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
SELECT s.id, v.alias_name, v.alias_type, 'Nagraj & Gokhale 2018; NCBI Taxonomy 5079; DOI: 10.4236/aim.2018.89046'
FROM species s
CROSS JOIN (VALUES
    ('Penicillium janthinellum Biourge', 'authority'),
    ('EU2D-21', 'strain'),
    ('NCIM 1368', 'strain'),
    ('紫色青霉', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '突变株 EU2D-21/NCIM 1368 在含 1% 纤维素粉和 2.5% 麦麸的液体培养基中产生胞外纤维素酶、α-淀粉酶和蛋白酶。表 1 粗酶液比活为纤维素酶 2.85 IU/mg、α-淀粉酶 3.08 IU/mg、蛋白酶 3.46 IU/mg；摘要给出的对应数值略有不同。粗酶液在 pH 4.5、50℃、1 h 条件下去除实验室菌株生物膜，结晶紫法最高去除率为 E. coli 85.5%、S. enterica 79.72%、P. aeruginosa 88.76% 和 S. aureus 87.42%。',
       'high',
       '液体发酵上清、DNS/滤纸酶活、淀粉酶和蛋白酶测定、结晶紫生物膜定量、扫描电镜；pH/温度筛选',
       '受控液体发酵、粗酶制备和体外生物膜去除研究',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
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
       '液体发酵基础培养基：1% cellulose powder + 2.5% wheat bran；KH2PO4、CaCl2、尿素、(NH4)2SO4、yeast extract、bacto-peptone、MgSO4·7H2O、FeSO4·7H2O、MnSO4·7H2O、ZnSO4·7H2O、CoCl2 和 Tween 80',
       30, 30,
       5.2, 5.2,
       '摇瓶好氧培养，180 rpm',
       'PDA 30℃培养 7 d；液体发酵 8 d；菌种每 3 个月继代',
       'P. janthinellum EU2D-21 在 PDA 斜面 30℃培养 7 d 后，以约 10^7 个来自 15 d PDA 斜面培养物的孢子接种 250 mL 三角瓶；每瓶含 70 mL 发酵培养基，初始 pH 5.2，30℃、180 rpm 培养 8 d。培养结束后 7500 rpm、10℃离心 10 min，取上清作为粗胞外酶液。论文用于生物膜去除时，将 2.5–10 mg 总蛋白粗酶液置于 50 mM 柠檬酸缓冲液（pH 4.5），50℃、450 rpm 处理 1 h。'
FROM species s
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '液体发酵基础培养基：1% cellulose powder + 2.5% wheat bran；KH2PO4、CaCl2、尿素、(NH4)2SO4、yeast extract、bacto-peptone、MgSO4·7H2O、FeSO4·7H2O、MnSO4·7H2O、ZnSO4·7H2O、CoCl2 和 Tween 80'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Eurotiomycetes、Eurotiales、Aspergillaceae、Penicillium 属；NCBI Taxonomy 5079 将 P. janthinellum 置于 Aspergillaceae。',
       '本文以菌株培养和胞外酶功能为重点，未报告可用于本项目的完整菌落或分生孢子形态测定；实验材料为突变株 EU2D-21/NCIM 1368。',
       '在 30℃、pH 5.2、180 rpm 液体发酵 8 d 后产生纤维素酶、α-淀粉酶和蛋白酶；粗酶液在 pH 4.5、50℃时显示较强的体外生物膜去除效果。',
       '菌株为实验室分离并保藏于 NCIM Resource Center；本文使用实验室细菌标准株形成的生物膜进行评价，不是临床分离株治疗试验。',
       '适用于纤维素/淀粉/蛋白底物复合酶生产、粗酶液体外抗生物膜筛选和胞外聚合物降解机制研究；表 1 与摘要的酶活数值需在后续复核时保留原文版本。',
       'Penicillium 属真菌可能产生菌株特异性次生代谢物和过敏风险；论文未提供该突变株的正式生物安全等级、毒素检测、临床有效性或医疗产品验证。粗酶液对实验室生物膜的去除不能替代体内、临床分离株和毒理评价。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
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
    'Bacterial Biofilm Degradation Using Extracellular Enzymes Produced by Penicillium janthinellum EU2D-21 under Submerged Fermentation',
    'Anil Kumar Nagraj; Digambar Gokhale',
    'Advances in Microbiology',
    2018,
    '10.4236/aim.2018.89046',
    'https://www.scirp.org/journal/paperinformation?paperid=87339',
    '中文编辑摘要：研究评价 Penicillium janthinellum 突变株 EU2D-21 在液体发酵中产生的胞外复合酶及其细菌生物膜去除能力。该复合酶含纤维素酶、α-淀粉酶和蛋白酶；摘要报告 30℃培养 8 d 后的最大比活分别为 2.61、3.04 和 3.39 IU/mg。粗酶液在 50℃处理 1 h 后，对 Escherichia coli、Salmonella enterica、Pseudomonas aeruginosa 和 Staphylococcus aureus 生物膜的去除率分别为 85.5%、79.72%、88.76% 和 87.42%。表 1 给出的比活值与摘要存在差异，项目保留这一原文不一致。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2018.89046')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Nagraj 和 Gokhale（2018）研究 P. janthinellum 突变株 EU2D-21（NCIM 1368）。菌株在 pH 5.2、含 1% 纤维素粉和 2.5% 麦麸的液体培养基中，30℃、180 rpm 培养 8 d；上清粗酶液含纤维素酶、α-淀粉酶和蛋白酶。表 1 报告比活分别为 2.85、3.08 和 3.46 IU/mg，而摘要报告对应数值为 2.61、3.04 和 3.39 IU/mg，数据库不擅自选择一个版本。粗酶液总蛋白 10 mg 在 50℃、1 h 处理后，结晶紫法测得 E. coli NCIM 2674 生物膜去除率 85.5%、S. enterica NCIM 2257 为 79.72%、P. aeruginosa NCIM 2200 为 88.76%、S. aureus NCIM 5021 为 87.42%；扫描电镜显示处理后生物膜结构松散或缺失。pH/温度筛选中，5 mg 总蛋白、50 mM 柠檬酸缓冲液 pH 4.5、50℃、1 h 条件表现最佳，而 pH 6.0 时各菌生物膜去除率低于约 15%。该证据支持菌株级液体发酵产酶和体外生物膜去除，不代表临床抗感染疗效。',
       'high',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.89046')
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '工业酶与生物膜控制研究',
       'Penicillium janthinellum EU2D-21 粗胞外酶液体外生物膜去除筛选',
       '成熟细菌生物膜中的多糖和蛋白质基质会降低抗菌处理的可达性，需要评估复合水解酶对生物膜基质的破坏能力。',
       '在 pH 5.2、30℃、180 rpm 的液体发酵中制备粗胞外酶液，使用结晶紫定量和扫描电镜评价其对 4 种实验室细菌生物膜的去除，并筛选 pH 3–6 和 40–50℃条件。',
       '粗酶液在 50℃、1 h 条件下对 4 种生物膜的结晶紫法去除率为 79.72%–88.76%，并伴随生物膜碳水化合物和蛋白质含量下降。该结果适合作为酶制剂和抗生物膜研究起点，仍需使用临床分离株、纯化酶、机制分析、细胞毒性和体内模型验证。',
       'research',
       'Nagraj & Gokhale 2018; DOI: 10.4236/aim.2018.89046'
FROM species s
WHERE s.slug = 'penicillium-janthinellum-eu2d-21'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Penicillium janthinellum EU2D-21 粗胞外酶液体外生物膜去除筛选'
  );

COMMIT;
