-- 从 Vanzzini-Zago et al. (2026) 补充 3 个墨西哥真菌性角膜炎病例中的稀有真菌。
-- 证据来自单病例/病例系列和实验室鉴定；不将病例结果外推为普遍致病性或临床治疗建议。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES ('人类病原相关', 'human-pathogen', '在人类临床样本或感染病例中检出并完成鉴定；菌株、宿主、感染部位和致病因果需分别核实。', 28)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Thyridariaceae', 'Parathyridaria', 'percutanea',
       'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Thyridariaceae; Parathyridaria; Parathyridaria percutanea',
       'NCBI Taxonomy 1489898; Vanzzini-Zago et al. 2026'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Thyridariaceae; Parathyridaria; Parathyridaria percutanea');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Sordariales', 'Chaetomiaceae', 'Subramaniula', 'asteroides',
       'Fungi; Ascomycota; Sordariomycetes; Sordariales; Chaetomiaceae; Subramaniula; Subramaniula asteroides',
       'NCBI Taxonomy 1738547; Vanzzini-Zago et al. 2026'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Sordariales; Chaetomiaceae; Subramaniula; Subramaniula asteroides');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Stachybotriaceae', 'Albifimbria', 'verrucaria',
       'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Stachybotriaceae; Albifimbria; Albifimbria verrucaria',
       'NCBI Taxonomy 1859699; former name Myrothecium verrucaria; Vanzzini-Zago et al. 2026'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Stachybotriaceae; Albifimbria; Albifimbria verrucaria');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'parathyridaria-percutanea', 'Parathyridaria percutanea', 'Parathyridaria percutanea（角膜病例分离株）', t.id, 'Mycology Unit Collection 29985', 'fungi',
       '墨西哥 Guerrero 患者角膜刮取物；病例有植物材料眼外伤史', '临床真菌风险，待安全审核', FALSE,
       'Parathyridaria percutanea 是一株从墨西哥患者角膜刮取物中分离并经 PCR 测序鉴定的稀有真菌。菌株保藏号为 Mycology Unit Collection 29985；ITS 扩增片段约 650 bp，523 nt 序列与 P. percutanea 100% 一致、query cover 98%，GenBank 登录号 PV425920。该病例在角膜外伤后出现角膜炎；论文报道的临床病例证据不等同于该物种所有菌株均具相同致病力。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Thyridariaceae; Parathyridaria; Parathyridaria percutanea'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'subramaniula-asteroides', 'Subramaniula asteroides', 'Subramaniula asteroides（角膜病例分离株）', t.id, 'Mycology Unit Collection 38930', 'fungi',
       '墨西哥 Guerrero 患者角膜刮取物；病例有锯木屑入眼史', '临床真菌风险，待安全审核', FALSE,
       'Subramaniula asteroides 是一株从墨西哥患者角膜刮取物中分离并经 D1/D2 测序鉴定的稀有子囊菌。菌株保藏号为 Mycology Unit Collection 38930；约 700 bp D1/D2 扩增片段中 410 nt 与 S. asteroides 100% 一致、query cover 100%，GenBank 登录号 PV425923。该病例表现为严重角膜炎并接受角膜移植，论文报告预后较差；病例结论不能替代系统性毒力或流行病学研究。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Sordariales; Chaetomiaceae; Subramaniula; Subramaniula asteroides'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'albifimbria-verrucaria', 'Albifimbria verrucaria', 'Albifimbria verrucaria（角膜病例分离株）', t.id, 'Mycology Unit Collection 39582', 'fungi',
       '墨西哥患者角膜刮取物；旧名 Myrothecium verrucaria', '临床真菌风险，待安全审核', FALSE,
       'Albifimbria verrucaria（旧名 Myrothecium verrucaria）是从墨西哥患者角膜刮取物中分离并经 D1/D2 测序鉴定的真菌。菌株保藏号为 Mycology Unit Collection 39582；约 700 bp D1/D2 扩增片段中的 536 nt 与 A. verrucaria 100% 一致、query cover 100%，GenBank 登录号 PZ514106。培养物形成孢子座和大量单细胞纺锤形分生孢子；论文报道患者经过局部抗真菌治疗后临床改善，但不构成普遍治疗方案。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Stachybotriaceae; Albifimbria; Albifimbria verrucaria'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s CROSS JOIN (VALUES ('Mycology Unit Collection 29985', 'culture-collection'), ('PV425920', 'genbank'), ('P. percutanea', 'abbreviation')) AS v(alias_name, alias_type)
WHERE s.slug = 'parathyridaria-percutanea' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s CROSS JOIN (VALUES ('Mycology Unit Collection 38930', 'culture-collection'), ('PV425923', 'genbank'), ('S. asteroides', 'abbreviation')) AS v(alias_name, alias_type)
WHERE s.slug = 'subramaniula-asteroides' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s CROSS JOIN (VALUES ('Mycology Unit Collection 39582', 'culture-collection'), ('PZ514106', 'genbank'), ('Myrothecium verrucaria', 'former-name'), ('A. verrucaria', 'abbreviation')) AS v(alias_name, alias_type)
WHERE s.slug = 'albifimbria-verrucaria' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, '墨西哥角膜刮取物中分离到 Mycology Unit Collection 29985；ITS 序列 PV425920 与 P. percutanea 100% 一致、query cover 98%。该条目支持单病例中的人类角膜感染相关记录，不代表物种级普遍致病性。', 'medium', '角膜刮取物培养、ITS PCR 测序、GenBank/MycoBank 比对', '人类角膜感染的病原鉴定和临床真菌监测', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE s.slug = 'parathyridaria-percutanea'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, '墨西哥角膜刮取物中分离到 Mycology Unit Collection 38930；D1/D2 序列 PV425923 与 S. asteroides 100% 一致、query cover 100%。该条目支持单病例中的人类角膜感染相关记录，不代表物种级普遍致病性。', 'medium', '角膜刮取物培养、D1/D2 PCR 测序、GenBank/MycoBank 比对', '人类角膜感染的病原鉴定和临床真菌监测', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE s.slug = 'subramaniula-asteroides'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, '墨西哥角膜刮取物中分离到 Mycology Unit Collection 39582；D1/D2 序列 PZ514106 与 A. verrucaria 100% 一致、query cover 100%。该条目支持单病例中的人类角膜感染相关记录，不代表物种级普遍致病性。', 'medium', '角膜刮取物培养、D1/D2 PCR 测序、GenBank/MycoBank 比对', '人类角膜感染的病原鉴定和临床真菌监测', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' WHERE s.slug = 'albifimbria-verrucaria'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, '血琼脂、巧克力琼脂、燕麦琼脂、Borelli 琼脂、麦芽提取物琼脂、V8 琼脂、SDA、含抗生素 SDA 和 PDA', 28, 28, '好氧培养', '常规观察 1 个月；P. percutanea 产孢结构出现时间存在正文/图注差异', 'P. percutanea 角膜样本培养 5 d 出现菌落；多种培养基在 28℃培养 1 个月，PDA 上观察到色素化球形分生孢子器。正文写约 3 周，图 1 图注写 6 周，项目保留该冲突。'
FROM species s WHERE s.slug = 'parathyridaria-percutanea' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name LIKE '血琼脂、巧克力琼脂%');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'MEA、OA 等培养基', 30, 40, '好氧培养', '4 周；40℃生长最佳，约 2 周观察到稀少瓶状产孢结构', 'S. asteroides 分离株在 30、35 和 40℃培养；3 个温度均可生长，40℃最佳。观察到小型卵圆形透明分生孢子，约 1 × 2 μm。'
FROM species s WHERE s.slug = 'subramaniula-asteroides' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'MEA、OA 等培养基');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'SDA、OA、MEA 和 EMA', 28, 28, '好氧培养', '约 1 个月；5 d 出现 SDA 菌落', 'A. verrucaria 角膜样本培养 5 d 出现棉絮状白灰色菌落；EMA 上可见黑色点状结构，显微观察显示孢子座和大量单细胞纺锤形分生孢子。'
FROM species s WHERE s.slug = 'albifimbria-verrucaria' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'SDA、OA、MEA 和 EMA');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Pleosporales、Thyridariaceae、Parathyridaria；NCBI Taxonomy 1489898。', '菌丝有色、具分隔；培养后可形成色素化球形分生孢子器，最大约 320 μm，椭圆形分生孢子平均约 4 × 2 μm。', '多种培养基 28℃培养；论文正文与图注对 PDA 产孢器出现时间分别写约 3 周和 6 周，项目不替作者消除该差异。', '本病例来自墨西哥 Guerrero 患者角膜刮取物，患者有植物材料眼外伤史；该属也被论文描述为环境植物病原相关真菌。', '适用于稀有角膜真菌 PCR 鉴定、培养形态与药敏资料整理。', '涉及人类角膜感染，需按临床真菌和感染性材料规范管理；单病例不能外推为所有菌株的同等风险。论文没有给出正式生物安全等级。', 'https://www.ncbi.nlm.nih.gov/nuccore/PV425920', 'paper-derived-draft'
FROM species s WHERE s.slug = 'parathyridaria-percutanea'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Sordariales、Chaetomiaceae、Subramaniula；NCBI Taxonomy 1738547。', '培养物可见菌丝和厚壁、似厚垣孢子的结构；约 2 周可观察到稀少瓶状产孢结构，产生小型卵圆形或三角形透明分生孢子，约 1 × 2 μm。', '30、35 和 40℃均能生长，40℃最佳；在 MEA 等培养基上观察到形态结构。', '本病例来自墨西哥 Guerrero 患者角膜刮取物，病例有锯木屑入眼史；论文将该菌描述为潜在机会性真菌。', '适用于稀有角膜真菌 D1/D2 鉴定、培养温度比较和体外药敏数据整理。', '涉及人类角膜感染，需按临床真菌和感染性材料规范管理；病例中临床预后较差，但不能据此推断物种级毒力。论文没有给出正式生物安全等级。', 'https://www.ncbi.nlm.nih.gov/nuccore/PV425923', 'paper-derived-draft'
FROM species s WHERE s.slug = 'subramaniula-asteroides'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Hypocreales、Stachybotriaceae、Albifimbria；NCBI Taxonomy 1859699；旧名 Myrothecium verrucaria。', '菌落呈白色至灰白色棉絮状；可见卷曲、有分隔的菌丝和孢子座，产生大量单细胞纺锤形分生孢子，约 6.5–8 × 2–3.5 μm。', '角膜样本在 SDA、OA、MEA 等培养基上生长；约 5 d 出现 SDA 菌落，后续可观察到孢子座和分生孢子。', '本病例来自墨西哥患者角膜刮取物；论文同时将该种描述为腐生、植物病原相关真菌，并报告其人类角膜感染病例。', '适用于旧名/现名对应、稀有角膜真菌 D1/D2 鉴定、形态记录和体外药敏资料整理。', '涉及人类角膜感染，需按临床真菌和感染性材料规范管理；论文没有给出正式生物安全等级，也不能将病例治疗结果直接外推为临床方案。', 'https://www.ncbi.nlm.nih.gov/nuccore/PZ514106', 'paper-derived-draft'
FROM species s WHERE s.slug = 'albifimbria-verrucaria'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Parathyridaria percutanea, Subramaniula asteroides, and Albifimbria verrucaria as Uncommon Causes of Keratitis in Mexican Patients: A Challenge in Their Identification and Treatment', 'Virginia Vanzzini-Zago; Ethel Guindo; Emmanuel Cabrera; Erika Córdova-Martínez; Patricia Manzano-Gayosso; Dolores Ríos y Valles-Valles; Ivette Hernández-Ayuso; Francisca Hernández-Hernández', 'Advances in Microbiology', 2026, '10.4236/aim.2026.168020', 'https://www.scirp.org/journal/paperinformation?paperid=153523', '中文编辑摘要：研究报告墨西哥 3 例由稀有真菌引起的角膜炎，分别鉴定为 Parathyridaria percutanea、Subramaniula asteroides 和 Albifimbria verrucaria。研究结合角膜刮取物培养、形态观察、ITS 或 D1/D2 PCR 测序、GenBank/MycoBank 比对和肉汤微量稀释药敏试验。3 个分离株保藏号分别为 29985、38930 和 39582；序列登录号分别为 PV425920、PV425923 和 PZ514106。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2026.168020'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Vanzzini-Zago 等（2026）从墨西哥 Guerrero 患者角膜刮取物中分离 Mycology Unit Collection 29985，并通过 ITS 约 650 bp 扩增、523 nt 序列分析和 PV425920 登录确认 P. percutanea；序列与该种 100% 一致、query cover 98%。病例有植物材料眼外伤史并出现角膜炎。该证据支持单病例角膜感染相关记录和分子鉴定，不代表物种级普遍致病性；论文药敏结果没有现行临床折点，不能直接转化为治疗建议。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.168020') WHERE s.slug = 'parathyridaria-percutanea'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Vanzzini-Zago 等（2026）从墨西哥 Guerrero 患者角膜刮取物中分离 Mycology Unit Collection 38930，并通过 D1/D2 约 700 bp 扩增、410 nt 序列分析和 PV425923 登录确认 S. asteroides；序列与该种 100% 一致、query cover 100%。病例有锯木屑入眼史，角膜炎治疗后预后较差并接受角膜移植。该证据支持单病例角膜感染相关记录和分子鉴定，不代表物种级普遍致病性；论文药敏结果没有现行临床折点。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.168020') WHERE s.slug = 'subramaniula-asteroides'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Vanzzini-Zago 等（2026）从墨西哥患者角膜刮取物中分离 Mycology Unit Collection 39582，并通过 D1/D2 约 700 bp 扩增、536 nt 序列分析和 PZ514106 登录确认 A. verrucaria；序列与该种 100% 一致、query cover 100%。病例出现角膜炎，培养物形成孢子座和纺锤形分生孢子，患者随后出现临床改善。该证据支持单病例角膜感染相关记录和分子鉴定，不代表物种级普遍致病性或治疗方案。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'human-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.168020') WHERE s.slug = 'albifimbria-verrucaria'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '临床真菌学与眼科微生物学', '稀有角膜真菌的培养—分子鉴定和病例证据整理', '角膜感染中的稀有丝状真菌形态可能不典型，单靠培养形态难以完成属种鉴定。', '结合角膜刮取物培养、显微形态、ITS/D1-D2 PCR 测序和 GenBank/MycoBank 比对，并把药敏结果与病例结局分开记录。', '建立 P. percutanea 单病例的培养、形态、PV425920 和体外 MIC 数据；不把单病例或药敏结果扩展为普遍治疗建议。', 'research', 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s WHERE s.slug = 'parathyridaria-percutanea' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '稀有角膜真菌的培养—分子鉴定和病例证据整理');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '临床真菌学与眼科微生物学', '稀有角膜真菌的培养—分子鉴定和病例证据整理', '角膜感染中的稀有丝状真菌可能出现不典型生殖结构，需要分子条形码辅助识别。', '结合角膜刮取物培养、形态观察、D1/D2 PCR 测序和 GenBank/MycoBank 比对，并记录培养温度和体外 MIC。', '建立 S. asteroides 单病例的培养温度、形态、PV425923 和体外 MIC 数据；临床预后较差只作为病例结果，不作为物种级毒力结论。', 'research', 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s WHERE s.slug = 'subramaniula-asteroides' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '稀有角膜真菌的培养—分子鉴定和病例证据整理');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '临床真菌学与眼科微生物学', '稀有角膜真菌的培养—分子鉴定和病例证据整理', 'A. verrucaria 可形成与其他丝状真菌相似的菌落和分生孢子结构，临床样本需结合分子方法确认。', '结合角膜刮取物培养、孢子座和纺锤形分生孢子观察、D1/D2 PCR 测序和体外肉汤微量稀释药敏。', '建立 A. verrucaria 单病例的旧名/现名、形态、PZ514106 和体外 MIC 数据；病例改善不等同于已验证的通用治疗方案。', 'research', 'Vanzzini-Zago et al. 2026; DOI: 10.4236/aim.2026.168020'
FROM species s WHERE s.slug = 'albifimbria-verrucaria' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '稀有角膜真菌的培养—分子鉴定和病例证据整理');

COMMIT;
