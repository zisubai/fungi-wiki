-- 从 Marín et al. (2018) 继续补充 3 个厄瓜多尔亚马孙原油污染环境内生真菌菌株。
-- 本轮只记录 DCPIP 定性筛选结果；论文未给这 3 株报告 IR/GC 定量百分比。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Diaporthe', 'sp. 4',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 4',
       'Marín et al. 2018; BLAST Diaporthe nothofagi; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 4');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Amphisphaeriales', 'Sporocadaceae', 'Pestalotiopsis', 'sp. 1',
       'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 1',
       'Marín et al. 2018; paper established ID; BLAST Neopestalotiopsis clavispora'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 1');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 7',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 7',
       'Marín et al. 2018; BLAST Colletotrichum taiwanense; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 7');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'diaporthe-sp-4-ceqca-n5035', 'Diaporthe sp. 4', 'Diaporthe sp. 4（CEQCA-N5035，近缘 BLAST 名 Diaporthe nothofagi）', t.id, 'CEQCA-N5035', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5035 的 BLAST 结果鉴定为 Diaporthe nothofagi，身份度 98%、query cover 100%；论文建立分类为 Diaporthe sp. 4。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入 IR/GC 定量名单，项目不把近缘 BLAST 名称写成已确认种。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Diaporthe; Diaporthe sp. 4'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'pestalotiopsis-sp-1-ceqca-n5103', 'Pestalotiopsis sp. 1', 'Pestalotiopsis sp. 1（CEQCA-N5103，近缘 BLAST 名 Neopestalotiopsis clavispora）', t.id, 'CEQCA-N5103', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5103 的 BLAST 结果鉴定为 Neopestalotiopsis clavispora，身份度 100%、query cover 99%；论文建立分类为 Pestalotiopsis sp. 1。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈中度部分澄清（++）。该菌株未进入 IR/GC 定量名单，项目保留论文 established ID。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Amphisphaeriales; Sporocadaceae; Pestalotiopsis; Pestalotiopsis sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-7-ceqca-n5036', 'Colletotrichum sp. 7', 'Colletotrichum sp. 7（CEQCA-N5036，近缘 BLAST 名 Colletotrichum taiwanense）', t.id, 'CEQCA-N5036', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）将 CEQCA-N5036 的 BLAST 结果鉴定为 Colletotrichum taiwanense，身份度和 query cover 均为 100%；论文建立分类为 Colletotrichum sp. 7。在含 1% 原油的 MSM 定性试验中，培养液 10 d 呈部分澄清（+）。该菌株未进入 IR/GC 定量名单，项目不把近缘 BLAST 名称写成已确认种。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 7'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5035', 'culture-collection'), ('Diaporthe nothofagi', 'closest-blast-name'), ('Diaporthe sp. 4', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'diaporthe-sp-4-ceqca-n5035' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5103', 'culture-collection'), ('Neopestalotiopsis clavispora', 'closest-blast-name'), ('Pestalotiopsis sp. 1', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'pestalotiopsis-sp-1-ceqca-n5103' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5036', 'culture-collection'), ('Colletotrichum taiwanense', 'closest-blast-name'), ('Colletotrichum sp. 7', 'paper-established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-7-ceqca-n5036' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5035 在 1% 原油 MSM 定性试验中 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'diaporthe-sp-4-ceqca-n5035'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5103 在 1% 原油 MSM 定性试验中 10 d 呈中度部分澄清（++）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'medium', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'pestalotiopsis-sp-1-ceqca-n5103'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5036 在 1% 原油 MSM 定性试验中 10 d 呈部分澄清（+）；论文未将该菌株纳入 IR/GC 定量表，功能证据限定于 DCPIP/颜色澄清筛选。', 'low', 'DCPIP 定性筛选；10 d 观察窗口；三重复培养', '原油污染环境的真菌生物修复初筛', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-7-ceqca-n5036'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP', 23, 23, '好氧；180 rpm 连续振荡', '定性 10 d；本批菌株未进入 30 d IR/GC 定量名单', '叶和茎表面消毒后分别在 WA/PDA 或 MEA 上分离；纯化菌株在 PDA 上培养 7 d，取 3 个 1 cm² 菌落琼脂块接入 50 mL MSM。定性试验在室温、180 rpm 下培养并记录颜色澄清程度，所有试验三重复。'
FROM species s WHERE s.slug IN ('diaporthe-sp-4-ceqca-n5035', 'pestalotiopsis-sp-1-ceqca-n5103', 'colletotrichum-sp-7-ceqca-n5036') AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Diaporthe；论文建立分类为 Diaporthe sp. 4，BLAST 最接近 D. nothofagi。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5035 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告 IR/GC 定量去除率。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物叶/茎内生组织。', '适用于 Diaporthe 内生真菌原油降解初筛和后续定量验证。', '近缘 BLAST 名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'diaporthe-sp-4-ceqca-n5035'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Amphisphaeriales、Sporocadaceae；论文建立分类为 Pestalotiopsis sp. 1，BLAST 最接近 N. clavispora。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5103 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 中度部分澄清（++）；未报告 IR/GC 定量去除率。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物叶/茎内生组织。', '适用于 Pestalotiopsis/Neopestalotiopsis 相关内生真菌原油降解初筛和后续分子复核。', '近缘 BLAST 名称不等于已确认种；仅有定性证据，不代表现场修复或代谢物安全评价；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'pestalotiopsis-sp-1-ceqca-n5103'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 7，BLAST 最接近 C. taiwanense。', '论文主要以 ITS/BLAST 和系统发育记录该操作分类单元，没有提供 CEQCA-N5036 的独立菌落或孢子定量形态。', '1% 原油 MSM 定性试验 10 d 部分澄清（+）；未报告 IR/GC 定量去除率。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物叶/茎内生组织。', '适用于 Colletotrichum 内生真菌原油降解初筛和后续定量验证。', '近缘 BLAST 名称不等于已确认种；仅有定性证据，不代表现场修复、植物致病性或代谢物安全评价；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-7-ceqca-n5036'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5035；BLAST 为 D. nothofagi（98% identity、100% query cover），论文建立分类为 Diaporthe sp. 4。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未报告 IR/GC 定量值。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'diaporthe-sp-4-ceqca-n5035' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5103；BLAST 为 N. clavispora（100% identity、99% query cover），论文建立分类为 Pestalotiopsis sp. 1。1% 原油 MSM 定性试验 10 d 呈中度部分澄清（++），未报告 IR/GC 定量值。', 'medium', 72
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'pestalotiopsis-sp-1-ceqca-n5103' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5036；BLAST 为 C. taiwanense（100% identity、100% query cover），论文建立分类为 Colletotrichum sp. 7。1% 原油 MSM 定性试验 10 d 呈部分澄清（+），未报告 IR/GC 定量值。', 'low', 68
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-7-ceqca-n5036' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的定性降解初筛', '环境分离株的早期筛选结果需要与菌株代码、ITS/BLAST 层级和颜色澄清等级一起保存，避免误写为定量去除率。', '在 MSM + 1% 原油 + DCPIP 体系中记录 10 d 内颜色澄清等级，并以 ITS/BLAST 结果与 CEQCA 菌株码对应。', 'CEQCA-N5035 和 N5036 为部分澄清（+），N5103 为中度部分澄清（++）；三株均未报告 IR/GC 百分比。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug IN ('diaporthe-sp-4-ceqca-n5035', 'pestalotiopsis-sp-1-ceqca-n5103', 'colletotrichum-sp-7-ceqca-n5036') AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的定性降解初筛');

COMMIT;
