-- 从 Marín et al. (2018) 补充 3 个厄瓜多尔亚马孙石油污染环境中的内生真菌条目。
-- 论文按 CEQCA 菌株码记录到操作分类单元；本轮保留论文的 sp. 层级，不把近缘 BLAST 名称误写成已确认种。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Xylaria', 'sp. 1',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 1',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 1');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Plectosphaerellaceae', 'Verticillium', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Plectosphaerellaceae; Verticillium; Verticillium sp.',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Plectosphaerellaceae; Verticillium; Verticillium sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 1',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 1',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 1');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'xylaria-sp-1-ceqca-n5012', 'Xylaria sp. 1', 'Xylaria sp. 1（CEQCA-N5012，石油烃降解内生真菌）', t.id, 'CEQCA-N5012', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物的内生组织中分离到 CEQCA-N5012，论文建立分类为 Xylaria sp. 1；BLAST 最接近 Xylaria adscendens，ITS 身份度 99%、覆盖度 100%。在 1% 原油最小盐培养基中，30 d 后 IR 测得总石油烃去除率 98.78%，GC 测得 99.82%。该条目保留为 Xylaria sp. 1，不将近缘比对名写成已确认种。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Xylaria; Xylaria sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'verticillium-sp-ceqca-n5006', 'Verticillium sp.', 'Verticillium sp.（CEQCA-N5006，石油烃降解内生真菌）', t.id, 'CEQCA-N5006', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物的内生组织中分离到 CEQCA-N5006，论文建立分类为 Verticillium sp.；BLAST 结果同样为 Verticillium sp.，ITS 身份度和覆盖度均为 100%。在 1% 原油最小盐培养基中，30 d 后 IR 测得总石油烃去除率 99.64%，GC 测得 92.41%。该条目是菌株级操作分类单元，不等同于项目中已有的 Verticillium dahliae。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Plectosphaerellaceae; Verticillium; Verticillium sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-1-ceqca-n5071', 'Colletotrichum sp. 1', 'Colletotrichum sp. 1（CEQCA-N5071，石油烃降解内生真菌）', t.id, 'CEQCA-N5071', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物的内生组织中分离到 CEQCA-N5071，论文建立分类为 Colletotrichum sp. 1；BLAST 最接近 Colletotrichum sp.，ITS 身份度和覆盖度均为 100%。在 1% 原油最小盐培养基中，30 d 后 IR 测得总石油烃去除率 97.46%，GC 测得 99.75%。该条目保留论文的 sp. 1 层级，不与项目中已有的 Colletotrichum gloeosporioides 合并。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5012', 'culture-collection'), ('Xylaria adscendens', 'closest-blast-name')) AS v(alias_name, alias_type)
WHERE s.slug = 'xylaria-sp-1-ceqca-n5012' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5006', 'culture-collection'), ('Verticillium sp.', 'established-id')) AS v(alias_name, alias_type)
WHERE s.slug = 'verticillium-sp-ceqca-n5006' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5071', 'culture-collection'), ('Colletotrichum sp.', 'closest-blast-name')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-1-ceqca-n5071' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5012 在 1% 原油最小盐培养基中培养 30 d 后，IR 测得总石油烃去除率 98.78%，GC 测得 99.82%；论文将其建立分类为 Xylaria sp. 1。该功能证据限定于本菌株和实验条件。', 'high', 'DCPIP 定性筛选；IR 总石油烃测定；GC-FID 定量；三重复培养', '原油污染环境的真菌生物修复筛选', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'xylaria-sp-1-ceqca-n5012'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5006 在 1% 原油最小盐培养基中培养 30 d 后，IR 测得总石油烃去除率 99.64%，GC 测得 92.41%；论文将其建立分类为 Verticillium sp.。该功能证据限定于本菌株和实验条件。', 'high', 'DCPIP 定性筛选；IR 总石油烃测定；GC-FID 定量；三重复培养', '原油污染环境的真菌生物修复筛选', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'verticillium-sp-ceqca-n5006'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5071 在 1% 原油最小盐培养基中培养 30 d 后，IR 测得总石油烃去除率 97.46%，GC 测得 99.75%；论文将其建立分类为 Colletotrichum sp. 1。该功能证据限定于本菌株和实验条件。', 'high', 'DCPIP 定性筛选；IR 总石油烃测定；GC-FID 定量；三重复培养', '原油污染环境的真菌生物修复筛选', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-1-ceqca-n5071'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP', 23, 23, '好氧；180 rpm 连续振荡', '定性 10 d；定量 30 d', '叶和茎表面消毒后分别在 WA/PDA 或 MEA 上分离；纯化菌株在 PDA 上培养 7 d，取 3 个 1 cm² 菌落琼脂块接入 50 mL MSM。定量试验使用 125 mL 锥形瓶，所有试验三重复。'
FROM species s WHERE s.slug IN ('xylaria-sp-1-ceqca-n5012', 'verticillium-sp-ceqca-n5006', 'colletotrichum-sp-1-ceqca-n5071') AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Xylaria；论文建立分类为 Xylaria sp. 1，最接近 BLAST 名称为 X. adscendens。', '论文主要以 ITS 序列和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5012 的菌落或孢子定量形态。', '在 1% 原油 MSM 中定性试验 5 d 完全澄清；30 d IR/GC 总石油烃去除率分别为 98.78% 和 99.82%。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和 ITS/功能数据关联。', '论文结果来自体外单菌株筛选，不代表田间修复效果、代谢物安全性或该属所有菌株的功能；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'xylaria-sp-1-ceqca-n5012'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Plectosphaerellaceae、Verticillium；论文建立分类为 Verticillium sp.。', '论文主要以 ITS 序列和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5006 的菌落或孢子定量形态。', '在 1% 原油 MSM 中定性试验 5 d 完全澄清；30 d IR/GC 总石油烃去除率分别为 99.64% 和 92.41%。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和菌株级 IR/GC 结果比较。', '论文结果来自体外单菌株筛选，不代表田间修复效果、代谢物安全性或与 V. dahliae 相同的生物学性质；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'verticillium-sp-ceqca-n5006'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 1。', '论文主要以 ITS 序列和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5071 的菌落或孢子定量形态。', '在 1% 原油 MSM 中定性试验 5 d 完全澄清；30 d IR/GC 总石油烃去除率分别为 97.46% 和 99.75%。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和菌株级 IR/GC 结果比较。', '论文结果来自体外单菌株筛选，不代表田间修复效果、代谢物安全性或与 C. gloeosporioides 相同的生物学性质；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-1-ceqca-n5071'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Total Petroleum Hydrocarbon Degradation by Endophytic Fungi from the Ecuadorian Amazon', 'Fernando Marín; Hugo Navarrete; Alexandra Narvaez-Trujillo', 'Advances in Microbiology', 2018, '10.4236/aim.2018.812070', 'https://scirp.org/journal/paperinformation?paperid=89597', '中文编辑摘要：研究从厄瓜多尔西南部原油污染天然生境的 23 种植物叶和茎组织中分离 133 个真菌内生菌。菌株先在含 1% 原油的最小盐培养基中进行 10 d DCPIP 定性筛选，再对优选菌株进行 30 d 定量试验，用红外光谱和 GC-FID 测定总石油烃去除率。Xylaria sp. 1、Verticillium sp. 和 Colletotrichum sp. 1 的 IR/GC 去除率分别为 98.78%/99.82%、99.64%/92.41% 和 97.46%/99.75%。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2018.812070'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5012，论文建立分类为 Xylaria sp. 1，BLAST 最接近 Xylaria adscendens（99% identity、100% query cover）。在 1% 原油 MSM 中培养 30 d 后，IR 总石油烃去除率为 98.78% ± 0.98%，GC 为 99.82% ± 0.02%。该结果支持菌株级原油烃降解候选记录，不等同于田间修复效果或物种级普遍功能。', 'high', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'xylaria-sp-1-ceqca-n5012' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5006，论文建立分类为 Verticillium sp.，ITS BLAST identity 和 query cover 均为 100%。在 1% 原油 MSM 中培养 30 d 后，IR 总石油烃去除率为 99.64% ± 0.21%，GC 为 92.41% ± 4.55%。该结果支持菌株级原油烃降解候选记录，不等同于田间修复效果或与 V. dahliae 相同的功能。', 'high', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'verticillium-sp-ceqca-n5006' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5071，论文建立分类为 Colletotrichum sp. 1，BLAST 最接近 Colletotrichum sp.（100% identity、100% query cover）。在 1% 原油 MSM 中培养 30 d 后，IR 总石油烃去除率为 97.46% ± 0.02%，GC 为 99.75% ± 0.01%。该结果支持菌株级原油烃降解候选记录，不等同于田间修复效果或与 C. gloeosporioides 相同的功能。', 'high', 91
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-1-ceqca-n5071' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的总石油烃降解筛选', '原油污染环境中的内生真菌可能具有利用烃类作为碳源的能力，需要从环境分离株中筛出可定量比较的候选菌。', '在 MSM + 1% 原油 + Tween 80 体系中先用 DCPIP 进行 10 d 定性筛选，再用 IR 和 GC-FID 对优选菌株培养 30 d 后的残余总石油烃进行测定。', 'CEQCA-N5012 的 IR/GC 去除率为 98.78%/99.82%，CEQCA-N5006 为 99.64%/92.41%，CEQCA-N5071 为 97.46%/99.75%；这些是体外筛选数据，仍需进一步验证。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug IN ('xylaria-sp-1-ceqca-n5012', 'verticillium-sp-ceqca-n5006', 'colletotrichum-sp-1-ceqca-n5071') AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的总石油烃降解筛选');

COMMIT;
