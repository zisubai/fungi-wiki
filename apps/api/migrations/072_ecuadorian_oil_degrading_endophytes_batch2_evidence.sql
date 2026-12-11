-- 从 Marín et al. (2018) 继续补充 3 个厄瓜多尔亚马孙石油污染环境内生真菌菌株。
-- 本轮跳过已入库的 CEQCA-N5012、N5006 和 N5071，保留论文的 established ID 层级。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Diaporthales', 'Diaporthaceae', 'Phomopsis', 'sp. 1',
       'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 1',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 1');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Lophiostomataceae', 'Saccharicola', 'sp. 1',
       'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 1',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 1');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Glomerellaceae', 'Colletotrichum', 'sp. 3',
       'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 3',
       'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 3');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'phomopsis-sp-1-ceqca-n5098', 'Phomopsis sp. 1', 'Phomopsis sp. 1（CEQCA-N5098，石油烃降解内生真菌）', t.id, 'CEQCA-N5098', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物内生组织中分离到 CEQCA-N5098，论文建立分类为 Phomopsis sp. 1；BLAST 结果为 Phomopsis sp.，ITS 身份度和覆盖度均为 100%。定性筛选中培养液 8 d 完全澄清；30 d 定量试验的 IR 总石油烃去除率为 90.67% ± 1.76%，论文未报告该菌株的 GC 值。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Diaporthales; Diaporthaceae; Phomopsis; Phomopsis sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'saccharicola-sp-1-ceqca-n5060', 'Saccharicola sp. 1', 'Saccharicola sp. 1（CEQCA-N5060，石油烃降解内生真菌）', t.id, 'CEQCA-N5060', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物内生组织中分离到 CEQCA-N5060，论文建立分类为 Saccharicola sp. 1；BLAST 结果为 Saccharicola sp.，ITS 身份度 97%、覆盖度 100%。定性筛选中培养液 8 d 完全澄清；30 d 定量试验的 IR 总石油烃去除率为 78.94% ± 0.26%，论文未报告该菌株的 GC 值。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Pleosporales; Lophiostomataceae; Saccharicola; Saccharicola sp. 1'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'colletotrichum-sp-3-ceqca-n5043', 'Colletotrichum sp. 3', 'Colletotrichum sp. 3（CEQCA-N5043，石油烃降解内生真菌）', t.id, 'CEQCA-N5043', 'fungi',
       '厄瓜多尔纳波省 Hollín-Loreto 公路 Las Minas 原油天然渗漏点附近植物的叶和茎内生组织', '待安全审核', FALSE,
       'Marín 等（2018）从厄瓜多尔亚马孙原油污染环境植物内生组织中分离到 CEQCA-N5043，论文建立分类为 Colletotrichum sp. 3；BLAST 最接近 Colletotrichum kahawae，ITS 身份度和覆盖度均为 100%。定性筛选中培养液 5 d 完全澄清；30 d 定量试验的 IR 总石油烃去除率为 86.53% ± 0.12%，论文未报告该菌株的 GC 值。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Glomerellales; Glomerellaceae; Colletotrichum; Colletotrichum sp. 3'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5098', 'culture-collection'), ('Phomopsis sp.', 'closest-blast-name')) AS v(alias_name, alias_type)
WHERE s.slug = 'phomopsis-sp-1-ceqca-n5098' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5060', 'culture-collection'), ('Saccharicola sp.', 'closest-blast-name')) AS v(alias_name, alias_type)
WHERE s.slug = 'saccharicola-sp-1-ceqca-n5060' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s CROSS JOIN (VALUES ('CEQCA-N5043', 'culture-collection'), ('Colletotrichum kahawae', 'closest-blast-name')) AS v(alias_name, alias_type)
WHERE s.slug = 'colletotrichum-sp-3-ceqca-n5043' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5098 在 1% 原油 MSM 中定性筛选 8 d 完全澄清；30 d 后 IR 总石油烃去除率为 90.67% ± 1.76%。论文未报告该菌株的 GC 值，功能证据限定于本菌株和 IR 条件。', 'medium', 'DCPIP 定性筛选；IR 总石油烃测定；三重复培养', '原油污染环境的真菌生物修复筛选', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'phomopsis-sp-1-ceqca-n5098'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5060 在 1% 原油 MSM 中定性筛选 8 d 完全澄清；30 d 后 IR 总石油烃去除率为 78.94% ± 0.26%。论文未报告该菌株的 GC 值，功能证据限定于本菌株和 IR 条件。', 'medium', 'DCPIP 定性筛选；IR 总石油烃测定；三重复培养', '原油污染环境的真菌生物修复筛选', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'saccharicola-sp-1-ceqca-n5060'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'CEQCA-N5043 在 1% 原油 MSM 中定性筛选 5 d 完全澄清；30 d 后 IR 总石油烃去除率为 86.53% ± 0.12%。论文未报告该菌株的 GC 值，功能证据限定于本菌株和 IR 条件。', 'medium', 'DCPIP 定性筛选；IR 总石油烃测定；三重复培养', '原油污染环境的真菌生物修复筛选', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' WHERE s.slug = 'colletotrichum-sp-3-ceqca-n5043'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP', 23, 23, '好氧；180 rpm 连续振荡', '定性 10 d；定量 30 d', '叶和茎表面消毒后分别在 WA/PDA 或 MEA 上分离；纯化菌株在 PDA 上培养 7 d，取 3 个 1 cm² 菌落琼脂块接入 50 mL MSM。定量试验使用 125 mL 锥形瓶，所有试验三重复。'
FROM species s WHERE s.slug IN ('phomopsis-sp-1-ceqca-n5098', 'saccharicola-sp-1-ceqca-n5060', 'colletotrichum-sp-3-ceqca-n5043') AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA 初始培养；最小盐培养基（MSM）+ 1% 原油 + Tween 80 + DCPIP');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Diaporthales、Diaporthaceae、Phomopsis；论文建立分类为 Phomopsis sp. 1。', '论文主要以 ITS 序列、BLAST 和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5098 的菌落或孢子定量形态。', '定性试验 8 d 完全澄清；30 d IR 总石油烃去除率 90.67% ± 1.76%；未报告 GC 值。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和 IR 定量数据整理。', '体外筛选结果不代表田间修复效果、代谢物安全性或 Phomopsis 属所有菌株的功能；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'phomopsis-sp-1-ceqca-n5098'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Pleosporales、Lophiostomataceae、Saccharicola；论文建立分类为 Saccharicola sp. 1。', '论文主要以 ITS 序列、BLAST 和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5060 的菌落或孢子定量形态。', '定性试验 8 d 完全澄清；30 d IR 总石油烃去除率 78.94% ± 0.26%；未报告 GC 值。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和低/中等去除率菌株比较。', '体外筛选结果不代表田间修复效果、代谢物安全性或 Saccharicola 属所有菌株的功能；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'saccharicola-sp-1-ceqca-n5060'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Glomerellales、Glomerellaceae、Colletotrichum；论文建立分类为 Colletotrichum sp. 3，BLAST 最接近 C. kahawae。', '论文主要以 ITS 序列、BLAST 和系统发育树记录该操作分类单元，未提供可独立归属于 CEQCA-N5043 的菌落或孢子定量形态。', '定性试验 5 d 完全澄清；30 d IR 总石油烃去除率 86.53% ± 0.12%；未报告 GC 值。', '厄瓜多尔亚马孙原油污染天然渗漏点附近植物的内生真菌；分离自叶或茎组织。', '适用于原油烃降解筛选、内生真菌生物修复候选评价和 Colletotrichum 菌株级功能比较。', '体外筛选结果不代表田间修复效果、代谢物安全性或与 C. kahawae 相同的物种级功能；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'colletotrichum-sp-3-ceqca-n5043'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5098，论文建立分类为 Phomopsis sp. 1，BLAST 结果为 Phomopsis sp.（100% identity、100% query cover）。定性筛选 8 d 完全澄清；30 d 后 IR 总石油烃去除率为 90.67% ± 1.76%，未报告 GC 值。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'phomopsis-sp-1-ceqca-n5098' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5060，论文建立分类为 Saccharicola sp. 1，BLAST 结果为 Saccharicola sp.（97% identity、100% query cover）。定性筛选 8 d 完全澄清；30 d 后 IR 总石油烃去除率为 78.94% ± 0.26%，未报告 GC 值。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'saccharicola-sp-1-ceqca-n5060' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Marín 等（2018）从厄瓜多尔亚马孙原油污染点附近植物内生组织中分离 CEQCA-N5043，论文建立分类为 Colletotrichum sp. 3，BLAST 最接近 Colletotrichum kahawae（100% identity、100% query cover）。定性筛选 5 d 完全澄清；30 d 后 IR 总石油烃去除率为 86.53% ± 0.12%，未报告 GC 值。', 'medium', 84
FROM species s JOIN function_tags ft ON ft.code = 'biodegradation' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.812070') WHERE s.slug = 'colletotrichum-sp-3-ceqca-n5043' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '环境生物技术与石油污染修复', '原油污染生境内生真菌的分层降解筛选', '不同内生真菌的原油降解能力差异较大，需要同时保留 DCPIP 定性澄清时间和 IR 定量去除率。', '在 MSM + 1% 原油体系中先进行 DCPIP 定性筛选，再用 IR 测定 30 d 后的总石油烃去除率；菌株级 ITS 结果与 CEQCA 代码对应保存。', 'CEQCA-N5098、N5060、N5043 的 IR 去除率分别为 90.67%、78.94% 和 86.53%；这些结果用于候选排序，不等同于现场修复性能。', 'research', 'Marín et al. 2018; DOI: 10.4236/aim.2018.812070'
FROM species s WHERE s.slug IN ('phomopsis-sp-1-ceqca-n5098', 'saccharicola-sp-1-ceqca-n5060', 'colletotrichum-sp-3-ceqca-n5043') AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '原油污染生境内生真菌的分层降解筛选');

COMMIT;
