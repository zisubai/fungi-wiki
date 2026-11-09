-- 从 Inácio et al. (2015) 补充 Pleurotus pulmonarius CCB20 在橙色废弃物固态培养中的酶产生和底物转化证据。
-- 本轮只添加 P. pulmonarius；文中 P. ostreatus、P. sajor-caju 等比较物种不重复写入。
-- 论文显示酶产生明确，但在 45 d 观察期内未检测到木质素降解，条目不夸大为全面木质纤维素降解菌。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae',
    'Pleurotus', 'pulmonarius',
    'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Pleurotaceae; Pleurotus; Pleurotus pulmonarius',
    'Inácio et al. 2015; DOI: 10.4236/aim.2015.51001'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Pleurotaceae; Pleurotus; Pleurotus pulmonarius'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'pleurotus-pulmonarius',
    'Pleurotus pulmonarius',
    '肺形侧耳',
    t.id,
    'CCB20',
    'fungi',
    '巴西巴拉那州 Maringá 橙汁加工产生的橙色固体废弃物；菌株来自圣保罗植物研究所菌种保藏',
    '待安全审核',
    FALSE,
    'Pleurotus pulmonarius CCB20 是一株可在橙色废弃物上生长的木腐真菌。45 d 固态培养中，果胶酶最高活性为 9.4 U/mL（第 35 d），漆酶最高活性为 12.2 U/mL（第 20 d）；锰过氧化物酶、β-葡萄糖苷酶和 β-木糖苷酶活性较低，淀粉酶、羧甲基纤维素酶和木聚糖酶均低于 1.5 U/mL。研究期内未检测到木质素降解，但底物蛋白含量增加约 4%，说明该体系更适合记录为橙色废弃物固态转化和酶生产候选菌株。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Pleurotaceae; Pleurotus; Pleurotus pulmonarius'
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
SELECT s.id, v.alias_name, v.alias_type, 'Inácio et al. 2015; DOI: 10.4236/aim.2015.51001'
FROM species s
CROSS JOIN (VALUES
    ('CCB20', 'strain'),
    ('Pleurotus pulmonarius (Fr.) Quél.', 'authority')
) AS v(alias_name, alias_type)
WHERE s.slug = 'pleurotus-pulmonarius'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 CCB20 在橙色废弃物固态培养中产生果胶酶和漆酶；果胶酶最高活性为 9.4 U/mL，漆酶最高活性为 12.2 U/mL。该证据支持特定底物和培养条件下的产酶能力。',
       'high',
       '固态培养时间程、DNS 还原糖法、ABTS 漆酶测定、MnP/AAO 光谱测定和重复实验统计',
       '橙色废弃物固态发酵和工业酶筛选',
       91
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
WHERE s.slug = 'pleurotus-pulmonarius'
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
       '菌株 CCB20 能够在橙色废弃物上定殖并引起固态底物转化和蛋白含量增加；但研究 45 d 内未观察到木质素降解，因此不能将本条目概括为已验证的全面木质纤维素降解功能。',
       'medium',
       '培养前后 NDF、ADF、纤维素、木质素、粗蛋白和抗氧化活性测定',
       '农业副产物固态转化和底物营养富集研究',
       78
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
WHERE s.slug = 'pleurotus-pulmonarius'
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
       '橙色废弃物固态培养基（橙浆、膜组织和果皮）+ 矿物培养液',
       28, 28,
       '好氧；黑暗静置固态培养',
       '最长 45 d；85% 初始含水量下约 8 d 完全定殖',
       '125 mL 锥形瓶装入 4 g 橙色废弃物，加入足量矿物培养液至初始含水量 85%；接种两个直径 15 mm、培养 7 d 的菌落琼脂块，28℃黑暗培养。菌种保藏条件为 4℃，小麦麸皮 20 g/L、琼脂 18 g/L 和矿物培养基。'
FROM species s
WHERE s.slug = 'pleurotus-pulmonarius'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '橙色废弃物固态培养基（橙浆、膜组织和果皮）+ 矿物培养液'
        AND c.temperature_min = 28
        AND c.temperature_max = 28
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、担子菌门、Agaricomycetes、Agaricales、Pleurotaceae、Pleurotus 属；论文使用 P. pulmonarius（Fr.）Quél. CCB20。',
       '本文未给出 CCB20 的独立菌落或子实体形态测定；仅报告其在 85% 初始含水量的橙色废弃物上约 8 d 完全定殖。',
       '在橙色废弃物固态培养中产生果胶酶、漆酶、MnP、β-葡萄糖苷酶和 β-木糖苷酶等；AAO 未检测到，研究期内未观察到木质素降解。',
       '木腐/白腐真菌类群；本研究菌株来自圣保罗植物研究所菌种保藏，培养底物为巴西 Maringá 橙汁加工残余物。',
       '适用于农业副产物固态发酵、果胶酶和漆酶生产、橙色废弃物资源化以及底物蛋白富集研究。',
       '论文未给出正式生物安全等级或食品/饲料审批信息；底物蛋白增加和抗氧化活性变化不能直接等同于可饲喂安全性，应用前需进行菌株、代谢物和工艺级安全评价。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'pleurotus-pulmonarius'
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
    'Production of Enzymes and Biotransformation of Orange Waste by Oyster Mushroom, Pleurotus pulmonarius (Fr.) Quél.',
    'Fabíola Dorneles Inácio; Roselene Oliveira Ferreira; Caroline Aparecida Vaz de Araujo; Rosane Marina Peralta; Cristina Giatti Marques de Souza',
    'Advances in Microbiology',
    2015,
    '10.4236/aim.2015.51001',
    'https://www.scirp.org/journal/paperinformation?paperid=52997',
    '中文编辑摘要：研究在橙色废弃物固态培养体系中评价 Pleurotus pulmonarius 产生水解酶和氧化酶的能力。果胶酶最高活性为 9.4 U/mL（培养 35 d），漆酶最高活性为 12.2 U/mL（培养 20 d）；MnP、β-葡萄糖苷酶和 β-木糖苷酶活性较低，淀粉酶、羧甲基纤维素酶和木聚糖酶均低于 1.5 U/mL，未检测到芳基醇氧化酶。培养 45 d 内未发生木质素降解，但底物蛋白含量增加约 4%。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2015.51001')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Inácio 等（2015）研究了 Pleurotus pulmonarius CCB20 在橙色废弃物上的固态培养。菌株在 28℃、85% 初始含水量条件下约 8 d 完全定殖，酶生产跟踪至 45 d。果胶酶最高活性为 9.4 ± 0.40 U/mL（第 35 d），漆酶最高活性为 12.2 ± 0.15 U/mL（第 20 d）；β-葡萄糖苷酶最高为 0.7 ± 0.01 U/mL，木聚糖酶为 0.7 ± 0.02 U/mL，β-木糖苷酶为 0.3 ± 0.03 U/mL，羧甲基纤维素酶为 0.6 ± 0.05 U/mL，淀粉酶为 1.1 ± 0.06 U/mL，MnP 为 0.07 ± 0.00 U/mL，未检测到 AAO。研究期内未观察到木质素降解，但底物蛋白含量从第 7 d 起显著增加，至末期增加约 4%。该证据支持 CCB20 在特定橙色废弃物固态体系中的果胶酶/漆酶生产，不代表全面木质纤维素降解或工业规模稳定产率。',
       'high',
       91
FROM species s
JOIN function_tags ft ON ft.code = 'enzyme-production'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.51001')
WHERE s.slug = 'pleurotus-pulmonarius'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '在 45 d 橙色废弃物固态培养中，NDF、ADF 和纤维素含量增加，研究期内未检测到木质素降解；培养造成底物蛋白含量增加约 4%，并使粗提物 ABTS 抗氧化活性从 100% 降至末期约 39%。该结果支持“底物转化和蛋白富集”记录，但不支持将 CCB20 在该条件下描述为有效木质素降解菌。',
       'medium',
       78
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.51001')
WHERE s.slug = 'pleurotus-pulmonarius'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '工业生物技术与农业副产物资源化',
       'Pleurotus pulmonarius CCB20 橙色废弃物固态产酶',
       '橙汁加工会产生大量含果胶和纤维的固体残余物，需要将其转化为可利用的酶制剂底物或增值生物质。',
       '使用橙浆、膜组织和果皮组成的橙色废弃物，在 28℃、85% 含水量的固态体系中培养 CCB20，跟踪水解酶、氧化酶、底物纤维和蛋白含量。',
       '果胶酶和漆酶分别达到 9.4 和 12.2 U/mL；底物蛋白增加约 4%，但 45 d 内未检测到木质素降解。该体系适合作为产酶和副产物资源化研究起点，仍需优化工艺并完成安全评价。',
       'research',
       'Inácio et al. 2015; DOI: 10.4236/aim.2015.51001'
FROM species s
WHERE s.slug = 'pleurotus-pulmonarius'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Pleurotus pulmonarius CCB20 橙色废弃物固态产酶'
  );

COMMIT;
