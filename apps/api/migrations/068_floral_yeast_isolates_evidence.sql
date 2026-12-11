-- 从 Kimura et al. (2025) 补充日本花瓣富集实验中 3 个未入库酵母物种的分离和 ITS 鉴定证据。
-- 论文研究的是富集/分离偏倚，不等同于这些物种已完成发酵性能验证；本迁移不添加 fermentation 功能标签。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', 'Lachancea', 'thermotolerans',
       'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Lachancea; Lachancea thermotolerans',
       'NCBI Taxonomy 381046; Kimura et al. 2025'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Lachancea; Lachancea thermotolerans');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Saccharomycetes', 'Saccharomycodales', 'Saccharomycodaceae', 'Hanseniaspora', 'valbyensis',
       'Fungi; Ascomycota; Saccharomycetes; Saccharomycodales; Saccharomycodaceae; Hanseniaspora; Hanseniaspora valbyensis',
       'NCBI Taxonomy 53685; Kimura et al. 2025'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycodales; Saccharomycodaceae; Hanseniaspora; Hanseniaspora valbyensis');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', 'Zygotorulaspora', 'florentina',
       'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Zygotorulaspora; Zygotorulaspora florentina',
       'NCBI Taxonomy 48255; Kimura et al. 2025'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Zygotorulaspora; Zygotorulaspora florentina');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'lachancea-thermotolerans', 'Lachancea thermotolerans', 'Lachancea thermotolerans（花源酵母分离株）', t.id,
       'BK-C-1 / BK-G-1 / BG-05-1 / CG-1–8 / CL-1–7 / CE-1–3, CE-5–8; closest culture AUMC 10763', 'fungi',
       '日本广岛县吴市花瓣样品；主要来源为 Camellia japonica，也涉及 Lilium japonicum 和 Gypsophila elegans', '待安全审核', FALSE,
       'Lachancea thermotolerans 是 Kimura 等（2025）花瓣富集实验中最常见的酵母之一。代表性分离株 BK-C-1、BK-G-1 和 BG-05-1 的 ITS 序列与 L. thermotolerans AUMC 10763 相似度为 99.3%；连续培养条件下 CG、CL 和 CE 系列多个分离株与该物种序列匹配度为 100%，参考登录号 KY495731。论文用于评估 Saccharomyces cerevisiae 富集方法，未直接验证这些分离株的发酵性能。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Lachancea; Lachancea thermotolerans'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'hanseniaspora-valbyensis', 'Hanseniaspora valbyensis', 'Hanseniaspora valbyensis（花源酵母分离株）', t.id,
       'BK-C-4/5 / BK-L-1 / BK-G-2 / BG-03-1 / BG-21-1 / BG-24-1/5 / BG-35-1; closest cultures CBS 311 and G101', 'fungi',
       '日本广岛县吴市 Camellia japonica、Lilium japonicum 和 Gypsophila elegans 花瓣样品', '待安全审核', FALSE,
       'Hanseniaspora valbyensis 是花瓣批量富集和直接分离中反复出现的酵母。代表性分离株 BK-C-4、BK-C-5 和 BK-L-1 与 CBS 311 序列相似度为 98.8%–99.1%；BK-G-2 和 BG-03-1 与 G101 相似度为 98.8%，BG-09-1 与 GE2 03 相似度为 99.7%。论文使用 ITS 测序进行群落鉴定，未对这些分离株做独立发酵性能实验。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycodales; Saccharomycodaceae; Hanseniaspora; Hanseniaspora valbyensis'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'zygotorulaspora-florentina', 'Zygotorulaspora florentina', 'Zygotorulaspora florentina（花源酵母分离株）', t.id,
       'BG-50-1 / BG-50-2 / BR-52-1; closest culture CBS 6078', 'fungi',
       '日本广岛县吴市 Camellia japonica 花瓣样品；批量高葡萄糖富集和精氨糖富集条件', '待安全审核', FALSE,
       'Zygotorulaspora florentina 在 Camellia japonica 花瓣的批量富集中被分离。BG-50-1 与 BG-50-2 的 ITS 序列与 CBS 6078 相似度分别为 99.5% 和 98.7%，BR-52-1 的相似度为 99.5%，参考登录号 KY106085。该结果说明花瓣富集可回收 Zygotorulaspora 类群，但论文没有直接测试其发酵产物或工业性能。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Saccharomycetes; Saccharomycetales; Saccharomycetaceae; Zygotorulaspora; Zygotorulaspora florentina'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s CROSS JOIN (VALUES ('AUMC 10763', 'closest-reference-culture'), ('KY495731', 'genbank'), ('flower yeast isolate', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'lachancea-thermotolerans' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s CROSS JOIN (VALUES ('CBS 311', 'closest-reference-culture'), ('G101', 'closest-reference-culture'), ('KU674848', 'genbank'), ('KP205834', 'genbank'), ('KP205835', 'genbank'), ('flower yeast isolate', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'hanseniaspora-valbyensis' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s CROSS JOIN (VALUES ('CBS 6078', 'closest-reference-culture'), ('KY106085', 'genbank'), ('flower yeast isolate', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'zygotorulaspora-florentina' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, ph_min, ph_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA；批量富集和连续培养选择体系', NULL, NULL, 4.0, 5.0, '批量静置或连续培养低速搅拌', '富集 2 周；连续培养稀释率 2.0 day−1，水力停留时间 0.5 d', '样品来自花瓣。批量条件包括曲霉米曲汁、500 g/L 葡萄糖或 10 g/L raffinose；连续培养包括 400 g/L 葡萄糖/乳酸或 400 g/L 葡萄糖/100 mL/L 乙醇。培养后在 PDA 上直接划线或稀释涂布分离，并用 ITS 测序鉴定。'
FROM species s WHERE s.slug = 'lachancea-thermotolerans' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA；批量富集和连续培养选择体系');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, ph_min, ph_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA；批量富集和连续培养选择体系', NULL, NULL, 4.0, 5.0, '批量静置或连续培养低速搅拌', '富集 2 周；连续培养稀释率 2.0 day−1，水力停留时间 0.5 d', 'H. valbyensis 分离株来自 Camellia、Lilium 和 Gypsophila 花瓣相关富集或分离。论文未报告分离株单独的最适温度，项目不补写具体培养温度。'
FROM species s WHERE s.slug = 'hanseniaspora-valbyensis' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA；批量富集和连续培养选择体系');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, ph_min, ph_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'PDA；批量高葡萄糖/raffinose 富集体系', NULL, NULL, 4.0, NULL, '批量静置培养', '富集 2 周', 'BG-50-1/2 和 BR-52-1 来自 Camellia japonica 花瓣富集；分离后在 PDA 上保存为独立菌株，ITS 序列与 CBS 6078 参考培养物比较。'
FROM species s WHERE s.slug = 'zygotorulaspora-florentina' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'PDA；批量高葡萄糖/raffinose 富集体系');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Saccharomycetes、Saccharomycetales、Saccharomycetaceae、Lachancea；NCBI Taxonomy 381046。', '本文主要进行菌落分离和 ITS 分子鉴定，没有提供可独立入库的细胞形态测量。', '在曲霉米曲汁、高葡萄糖、raffinose、乳酸和乙醇选择体系中均可回收相关分离株；连续培养的多个分离株与参考序列匹配度达 100%。', '与日本广岛花瓣微环境相关，主要样品为 Camellia japonica；本文结果反映富集体系中的回收偏倚，不等同于自然丰度。', '适用于花源酵母分离、ITS 条形码鉴定、批量/连续富集体系比较和酵母资源筛选。', '论文未报告人体或动物致病性及正式生物安全等级；没有直接完成发酵性能或工业安全验证，条目保持 draft。', 'https://www.ncbi.nlm.nih.gov/nuccore/KY495731', 'paper-derived-draft'
FROM species s WHERE s.slug = 'lachancea-thermotolerans'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Saccharomycetes、Saccharomycodales、Saccharomycodaceae、Hanseniaspora；NCBI Taxonomy 53685。', '本文不以形态测量为主要结果，主要依据花瓣分离、菌落回收和 ITS 序列相似度进行记录。', '在批量曲霉米曲汁、高葡萄糖和 raffinose 条件中均回收相关分离株；不同分离株与 CBS 311、G101 或 GE2 03 参考序列的相似度为 98.0%–99.7%。', '与日本广岛 Camellia japonica、Lilium japonicum 和 Gypsophila elegans 花瓣相关；结果不代表三种花上的自然丰度比较。', '适用于花源酵母多样性、培养富集偏倚和 ITS 分子鉴定研究。', '论文未报告人体或动物致病性、正式生物安全等级或独立发酵性能；不因“flower yeast”标签直接推断可用于食品生产。', 'https://www.ncbi.nlm.nih.gov/nuccore/KU674848', 'paper-derived-draft'
FROM species s WHERE s.slug = 'hanseniaspora-valbyensis'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Saccharomycetes、Saccharomycetales、Saccharomycetaceae、Zygotorulaspora；NCBI Taxonomy 48255。', '本文主要提供分离株代码、参考培养物和 ITS 相似度，未提供可独立入库的细胞形态测量。', 'BG-50-1/2 和 BR-52-1 来自批量花瓣富集；与 CBS 6078 参考序列相似度为 98.7%–99.5%。', '与日本广岛 Camellia japonica 花瓣微环境相关；结果说明富集体系可回收该物种，不等同于自然群落定量。', '适用于花源酵母资源调查、ITS 鉴定和培养基选择偏倚研究。', '论文未报告人体或动物致病性、正式生物安全等级或工业发酵性能；条目保持 draft 和待安全审核。', 'https://www.ncbi.nlm.nih.gov/nuccore/KY106085', 'paper-derived-draft'
FROM species s WHERE s.slug = 'zygotorulaspora-florentina'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Reexamining the Effects of Media and Selective Pressures in Saccharomyces cerevisiae Isolation from Floral Samples', 'Zen-Ichiro Kimura; Mako Eita; Kento Kihara; Rino Kato; Souta Ihara; Yuya Itoiri; Kokoro Shindo; Hiroki Kuriyama; Takuya Fujihira; Yuki Iwasaki', 'Advances in Microbiology', 2025, '10.4236/aim.2025.155019', 'https://www.scirp.org/journal/paperinformation?paperid=142712', '中文编辑摘要：研究以日本花瓣样品为来源，比较曲霉米曲汁、高葡萄糖、raffinose、乳酸和乙醇等批量或连续富集条件对酵母回收的影响。ITS 测序显示，Lachancea thermotolerans、Hanseniaspora valbyensis、Zygotorulaspora florentina 等酵母在多个条件中被回收；S. cerevisiae 仅获得一个批量分离株 BR-38-1。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2025.155019'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Kimura 等（2025）从日本广岛花瓣样品的批量和连续富集体系中回收 L. thermotolerans 分离株。BK-C-1、BK-G-1 和 BG-05-1 与 AUMC 10763 的 ITS 序列相似度为 99.3%，CG/CL/CE 系列多个分离株与该参考序列匹配度为 100%，GenBank 参考登录号 KY495731。该证据支持花源酵母分离和 ITS 鉴定，不代表已完成独立发酵性能验证。', 'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2025.155019') WHERE s.slug = 'lachancea-thermotolerans' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Kimura 等（2025）从日本花瓣相关批量富集中回收 H. valbyensis。BK-C-4/5、BK-L-1 等分离株与 CBS 311 参考序列相似度为 98.8%–99.1%；BK-G-2、BG-03-1 与 G101 相似度为 98.8%，BG-09-1 与 GE2 03 相似度为 99.7%。该证据支持花源酵母分离和 ITS 鉴定，不代表所有分离株具有相同发酵表型。', 'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2025.155019') WHERE s.slug = 'hanseniaspora-valbyensis' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Kimura 等（2025）从 Camellia japonica 花瓣批量富集中回收 Z. florentina。BG-50-1 与 BG-50-2 与 CBS 6078 的 ITS 序列相似度分别为 99.5% 和 98.7%，BR-52-1 的相似度为 99.5%，参考登录号 KY106085。该证据支持花源酵母分离和 ITS 鉴定，不代表已完成工业发酵性能或食品安全验证。', 'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2025.155019') WHERE s.slug = 'zygotorulaspora-florentina' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '真菌资源与培养方法', '花瓣样品中花源酵母的富集、分离和 ITS 鉴定', '目标酵母在花瓣环境中可能被其他酵母和霉菌掩盖，单一富集条件不能代表目标物种的真实回收能力。', '比较曲霉米曲汁、高葡萄糖、raffinose、乳酸和乙醇选择体系，并用 PDA 直接划线/稀释涂布后进行 ITS 测序。', '获得多个与 L. thermotolerans 参考序列高度匹配的花源分离株，证明连续富集体系中该物种可占优势；未进行独立发酵性能测试。', 'research', 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s WHERE s.slug = 'lachancea-thermotolerans' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '花瓣样品中花源酵母的富集、分离和 ITS 鉴定');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '真菌资源与培养方法', '花瓣样品中花源酵母的富集、分离和 ITS 鉴定', '花源酵母群落多样，传统面向 S. cerevisiae 的选择条件可能同时回收 Hanseniaspora 等非目标酵母。', '使用批量富集、PDA 分离和 ITS 测序，比较不同花瓣来源与富集条件下的物种回收情况。', '获得 H. valbyensis 的多个花源分离株和参考序列匹配数据，为花源酵母多样性研究提供可追溯记录；不将“花源酵母”直接写成食品生产菌株。', 'research', 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s WHERE s.slug = 'hanseniaspora-valbyensis' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '花瓣样品中花源酵母的富集、分离和 ITS 鉴定');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '真菌资源与培养方法', 'Camellia japonica 花瓣中 Zygotorulaspora 分离株的 ITS 鉴定', '花瓣样品的批量富集可能回收低丰度或非目标酵母，需要将分离株代码、参考培养物和序列相似度对应起来。', '在高葡萄糖/raffinose 批量富集后进行 PDA 分离，使用 ITS 测序并与 CBS 6078 参考序列比较。', '获得 BG-50-1、BG-50-2 和 BR-52-1 三个分离株的序列相似度数据；没有直接验证发酵产物、产率或食品安全。', 'research', 'Kimura et al. 2025; DOI: 10.4236/aim.2025.155019'
FROM species s WHERE s.slug = 'zygotorulaspora-florentina' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = 'Camellia japonica 花瓣中 Zygotorulaspora 分离株的 ITS 鉴定');

COMMIT;
