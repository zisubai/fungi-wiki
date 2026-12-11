-- 从 Thi et al. (2015) 补充 3 个野生蘑菇子实体来源的抗稻瘟菌真菌分离株。
-- 论文只将 ITS 结果鉴定到属级；本轮保留菌株代码和 sp. 层级，不扩写成具体种。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Xylariales', 'Xylariaceae', 'Annulohypoxylon', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Annulohypoxylon; Annulohypoxylon sp.',
       'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Annulohypoxylon; Annulohypoxylon sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Sordariomycetes', 'Trichosphaeriales', 'Trichosphaeriaceae', 'Nigrospora', 'sp.',
       'Fungi; Ascomycota; Sordariomycetes; Trichosphaeriales; Trichosphaeriaceae; Nigrospora; Nigrospora sp.',
       'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Trichosphaeriales; Trichosphaeriaceae; Nigrospora; Nigrospora sp.');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Penicillium', 'sp.',
       'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.',
       'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'annulohypoxylon-sp-s9', 'Annulohypoxylon sp.', 'Annulohypoxylon sp.（S9，野生蘑菇来源抗稻瘟菌分离株）', t.id, 'S9', 'fungi',
       '日本岛根县稻田环境采集的野生蘑菇子实体', '待安全审核', FALSE,
       'Thi 等（2015）从日本岛根县野生蘑菇子实体中分离到 S9，ITS 序列结果与 Annulohypoxylon sp. 相似。S9 培养滤液处理后稻瘟菌 Magnaporthe oryzae 孢子萌发率为 0%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成受到显著抑制。论文未鉴定到具体物种，项目按 Annulohypoxylon sp. 单独记录。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Xylariales; Xylariaceae; Annulohypoxylon; Annulohypoxylon sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'nigrospora-sp-s5', 'Nigrospora sp.', 'Nigrospora sp.（S5，野生蘑菇来源抗稻瘟菌分离株）', t.id, 'S5', 'fungi',
       '日本岛根县稻田环境采集的野生蘑菇子实体', '待安全审核', FALSE,
       'Thi 等（2015）从日本岛根县野生蘑菇子实体中分离到 S5，ITS 序列结果与 Nigrospora sp. 相似。S5 培养滤液处理后稻瘟菌孢子萌发率为 0.9% ± 2.0%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成受到显著抑制。论文未鉴定到具体物种，项目不把相关文献中的 N. sphaerica 或 N. oryzae 直接套用于 S5。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Trichosphaeriales; Trichosphaeriaceae; Nigrospora; Nigrospora sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'penicillium-sp-o1', 'Penicillium sp.', 'Penicillium sp.（O1，大阪野生蘑菇来源抗稻瘟菌分离株）', t.id, 'O1', 'fungi',
       '日本大阪府稻田环境采集的野生蘑菇子实体', '待安全审核', FALSE,
       'Thi 等（2015）从日本大阪府野生蘑菇子实体中分离到 O1，ITS 序列结果与 Penicillium sp. 相似。O1 培养滤液处理后稻瘟菌孢子萌发率为 2.9% ± 5.9%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成受到显著抑制。项目保留 O1 菌株级记录，不与已有的 Penicillium chrysogenum 或 Penicillium janthinellum 合并。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Penicillium; Penicillium sp.'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
FROM species s CROSS JOIN (VALUES ('S9', 'isolate-code'), ('Annulohypoxylon sp.', 'its-identification')) AS v(alias_name, alias_type)
WHERE s.slug = 'annulohypoxylon-sp-s9' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
FROM species s CROSS JOIN (VALUES ('S5', 'isolate-code'), ('Nigrospora sp.', 'its-identification')) AS v(alias_name, alias_type)
WHERE s.slug = 'nigrospora-sp-s5' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
FROM species s CROSS JOIN (VALUES ('O1', 'isolate-code'), ('Penicillium sp.', 'its-identification')) AS v(alias_name, alias_type)
WHERE s.slug = 'penicillium-sp-o1' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'S9 的培养滤液使 M. oryzae 孢子萌发率为 0%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，滤液预处理大麦叶片后病斑形成显著减少。该证据限定于 S9 培养滤液及试验条件。', 'medium', 'PSB 培养滤液、热处理、乙酸乙酯萃取、显微镜观察和大麦叶片预处理试验', '稻瘟病生物防治候选筛选', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' WHERE s.slug = 'annulohypoxylon-sp-s9'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'S5 的培养滤液使 M. oryzae 孢子萌发率为 0.9% ± 2.0%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，滤液预处理大麦叶片后病斑形成显著减少。该证据限定于 S5 培养滤液及试验条件。', 'medium', 'PSB 培养滤液、热处理、乙酸乙酯萃取、显微镜观察和大麦叶片预处理试验', '稻瘟病生物防治候选筛选', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' WHERE s.slug = 'nigrospora-sp-s5'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id, 'O1 的培养滤液使 M. oryzae 孢子萌发率为 2.9% ± 5.9%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，滤液预处理大麦叶片后病斑形成显著减少。该证据限定于 O1 培养滤液及试验条件。', 'medium', 'PSB 培养滤液、热处理、乙酸乙酯萃取、显微镜观察和大麦叶片预处理试验', '稻瘟病生物防治候选筛选', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' WHERE s.slug = 'penicillium-sp-o1'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, '含氯霉素的马铃薯蔗糖琼脂（PSA）；马铃薯蔗糖肉汤（PSB）', 27, 27, '好氧；暗培养并振荡', 'PSA 分离 14 d；PSB 培养滤液制备 10 d', '野生蘑菇子实体组织经 80% 乙醇 2 min、1% 次氯酸钠 3 min 表面消毒，接种含氯霉素 200 μg/mL 的 PSA，27℃培养 14 d。单菌落在 PSB 中 27℃、暗处、120 rpm 培养 10 d，培养液经 0.2 μm 膜过滤。'
FROM species s WHERE s.slug IN ('annulohypoxylon-sp-s9', 'nigrospora-sp-s5', 'penicillium-sp-o1') AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = '含氯霉素的马铃薯蔗糖琼脂（PSA）；马铃薯蔗糖肉汤（PSB）');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Xylariales、Xylariaceae、Annulohypoxylon；论文仅鉴定到 Annulohypoxylon sp.。', '本文未给出 S9 的独立菌落或产孢形态定量，主要依据 ITS 区域序列与属级名称对应。', '培养滤液处理后 M. oryzae 孢子萌发率为 0%；热处理和乙酸乙酯萃取结果提示活性成分可能包含低分子代谢物，但论文没有确定具体化合物。', '2010 年从日本岛根县野生蘑菇子实体中分离；原始研究将其作为野生蘑菇相关真菌进行稻瘟病拮抗筛选。', '适用于稻瘟病生物防治候选筛选、培养滤液活性评价和野生蘑菇共生/寄生真菌资源调查。', '体外培养滤液和大麦叶片试验不能直接证明田间防效、代谢物安全性或物种级普遍拮抗能力；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'annulohypoxylon-sp-s9'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Sordariomycetes、Trichosphaeriales、Trichosphaeriaceae、Nigrospora；论文仅鉴定到 Nigrospora sp.。', '本文未给出 S5 的独立菌落或分生孢子定量，主要依据 ITS 区域序列与属级名称对应。', '培养滤液处理后 M. oryzae 孢子萌发率为 0.9% ± 2.0%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成显著减少。', '2009 年从日本岛根县野生蘑菇子实体中分离；研究未将其直接命名为 N. sphaerica 或 N. oryzae。', '适用于稻瘟病生物防治候选筛选、培养滤液活性评价和 Nigrospora 属分离株的功能比较。', '体外培养滤液和大麦叶片试验不能直接证明田间防效或代谢物安全性；不得把相关文献中其他 Nigrospora 物种的化合物结论直接归给 S5，条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'nigrospora-sp-s5'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Eurotiomycetes、Eurotiales、Aspergillaceae、Penicillium；论文仅鉴定到 Penicillium sp.。', '本文未给出 O1 的独立菌落或分生孢子定量，主要依据 ITS 区域序列与属级名称对应。', '培养滤液处理后 M. oryzae 孢子萌发率为 2.9% ± 5.9%；乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成显著减少。', '2010 年从日本大阪府野生蘑菇子实体中分离；O1 与已有 Penicillium chrysogenum、P. janthinellum 不是同一篇论文确认的物种条目。', '适用于稻瘟病生物防治候选筛选、培养滤液和乙酸乙酯可溶性活性比较。', '体外培养滤液和大麦叶片试验不能直接证明田间防效、代谢物安全性或 Penicillium 属所有菌株的普遍功能；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'penicillium-sp-o1'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Inhibition of Magnaporthe oryzae by Culture Filtrates of Fungi Isolated from Wild Mushrooms', 'Quyet Nguyen Thi; Kana Ueda; Junichi Kihara; Makoto Ueno', 'Advances in Microbiology', 2015, '10.4236/aim.2015.510071', 'https://www.scirp.org/journal/paperinformation?paperid=59485', '中文编辑摘要：研究从日本 46 份野生蘑菇子实体样品中获得 105 个真菌分离株，并对其中 90 个菌株的培养滤液进行稻瘟菌感染行为评价。20 个滤液抑制稻瘟菌孢子萌发；其中 O1、S5 和 S9 的滤液乙酸乙酯提取物抑制孢子萌发和附着胞形成，预处理大麦叶片后病斑形成显著减少。ITS 序列将这些活性分离株分别对应到 Penicillium sp.、Nigrospora sp. 和 Annulohypoxylon sp.。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2015.510071'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Thi 等（2015）从日本岛根县野生蘑菇子实体中分离 S9，ITS 结果与 Annulohypoxylon sp. 相似。S9 培养滤液使 M. oryzae 孢子萌发率为 0%；乙酸乙酯提取物显著抑制孢子萌发和附着胞形成。喷施 S9 培养滤液后再接种稻瘟菌，预处理大麦叶片的病斑形成显著少于蒸馏水和 PSB 对照。该证据支持菌株级生物防治候选筛选，不等同于田间防效。', 'medium', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.510071') WHERE s.slug = 'annulohypoxylon-sp-s9' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Thi 等（2015）从日本岛根县野生蘑菇子实体中分离 S5，ITS 结果与 Nigrospora sp. 相似。S5 培养滤液处理后 M. oryzae 孢子萌发率为 0.9% ± 2.0%；乙酸乙酯提取物显著抑制孢子萌发和附着胞形成。喷施 S5 培养滤液后再接种稻瘟菌，预处理大麦叶片的病斑形成显著少于对照。该证据支持菌株级生物防治候选筛选，不外推为 N. sphaerica 或 N. oryzae 的物种级结论。', 'medium', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.510071') WHERE s.slug = 'nigrospora-sp-s5' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id, 'Thi 等（2015）从日本大阪府野生蘑菇子实体中分离 O1，ITS 结果与 Penicillium sp. 相似。O1 培养滤液处理后 M. oryzae 孢子萌发率为 2.9% ± 5.9%；乙酸乙酯提取物显著抑制孢子萌发和附着胞形成。喷施 O1 培养滤液后再接种稻瘟菌，预处理大麦叶片的病斑形成显著少于对照。该证据支持菌株级生物防治候选筛选，不等同于已有 Penicillium 物种条目的功能结论。', 'medium', 86
FROM species s JOIN function_tags ft ON ft.code = 'biocontrol' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2015.510071') WHERE s.slug = 'penicillium-sp-o1' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '植物病害生物防治', '野生蘑菇来源真菌培养滤液抑制稻瘟病感染', '稻瘟菌抗药性和病害暴发推动了对新型微生物源抑菌物质和拮抗真菌的筛选。', '从野生蘑菇子实体分离真菌，在 PSB 中制备培养滤液，结合热处理、乙酸乙酯萃取、孢子萌发/附着胞显微观察和大麦叶片预处理评价活性。', 'O1、S5、S9 的培养滤液均显著减少稻瘟菌相关感染行为和大麦叶片病斑；结果属于研究级体外/温室前筛选，仍需田间验证、活性成分鉴定和安全评价。', 'research', 'Thi et al. 2015; DOI: 10.4236/aim.2015.510071'
FROM species s WHERE s.slug IN ('annulohypoxylon-sp-s9', 'nigrospora-sp-s5', 'penicillium-sp-o1') AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '野生蘑菇来源真菌培养滤液抑制稻瘟病感染');

COMMIT;
