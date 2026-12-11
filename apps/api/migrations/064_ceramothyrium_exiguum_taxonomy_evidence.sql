-- 从 Yen et al. (2018) 补充 Ceramothyrium exiguum VTCCF-1209 的分类、培养和形态证据。
-- 该论文没有给出功能验证或正式生物安全等级，条目保持 draft。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Chaetothyriales', 'Chaetothyriaceae',
       'Ceramothyrium', 'exiguum',
       'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium exiguum',
       'Yen et al. 2018; DOI: 10.4236/aim.2018.84021; MycoBank MB824818'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium exiguum');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'ceramothyrium-exiguum', 'Ceramothyrium exiguum', NULL, t.id,
       'VTCCF-1209 / NBRC 111198', 'fungi',
       '越南坚江省富国国家公园淹没腐烂阔叶树落叶；2011 年 11 月采集',
       '待安全审核', FALSE,
       'Ceramothyrium exiguum 是从越南富国国家公园淹没腐烂落叶中分离并描述的新无性型真菌。菌株 VTCCF-1209（NBRC 111198）在 25℃培养 7 d 后，LCA 菌落深棕色、平展，直径约 10–15 mm；通气 3–4 d 后易产孢。其分生孢子为有色三辐射状结构，主轴通常 5 个细胞、长 50–70 μm，基部可生出 1–2 条较短侧臂。MycoBank 编号为 MB824818。',
       'draft', NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium exiguum'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s CROSS JOIN (VALUES ('VTCCF-1209', 'strain'), ('NBRC 111198', 'culture-collection'), ('VTCC-F-H-1209', 'culture-collection'), ('MB824818', 'mycobank')) AS v(alias_name, alias_type)
WHERE s.slug = 'ceramothyrium-exiguum'
  AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, '低营养碳琼脂（LCA）、马铃薯胡萝卜琼脂（PCA）和马铃薯葡萄糖琼脂（PDA）', 25, 25,
       '通气诱导产孢', '菌落 7 d；通气 3–4 d 产孢',
       '落叶湿室处理 3–10 d 后切片置于 LCA，使用显微操作器进行单孢分离获得纯培养。菌落在 25℃培养；C. exiguum 在 LCA 上深棕色、平展，在 PDA 上深灰色、扭曲，7 d 直径约 10–15 mm。'
FROM species s WHERE s.slug = 'ceramothyrium-exiguum'
  AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name LIKE '低营养碳琼脂（LCA）、马铃薯胡萝卜琼脂%');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id,
       '真菌界、子囊菌门、Eurotiomycetes、Chaetothyriales、Chaetothyriaceae、Ceramothyrium 属；论文以 MB824818 描述为新无性型。LSU 登录号 LC360295，ITS 登录号 LC360298。',
       '菌丝有色，宽约 2–2.5 μm；无分生孢子梗，产孢细胞间生于菌丝。分生孢子全芽生、有色、三辐射状，主轴通常 5 个细胞、偶见 6 个，长 50–70 μm、宽 2.0–2.5 μm；从基部细胞生出 1–2 条侧臂，侧臂具 3–4 个隔膜，长 25–50 μm、宽 2.0–2.5 μm。',
       '在常规培养基上生长缓慢；通气 3–4 d 后容易产孢。分子分析使用 25℃麦芽提取物琼脂培养 10 d 的菌落小块提取 DNA，LSU D1/D2 和 ITS 均用于系统发育。',
       '适用于水生/落叶微真菌分离、无性型形态比较、菌种保藏和 ITS/LSU 分类鉴定。',
       '论文未报告人体或动物致病性、正式生物安全等级、环境释放风险或工业功能；不应将分类学和培养数据外推为生防、产酶或医学应用。',
       'https://www.ncbi.nlm.nih.gov/nuccore/LC360295', 'paper-derived-draft'
FROM species s WHERE s.slug = 'ceramothyrium-exiguum'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Three New Anamorph of Ceramothyrium from Fallen Leaves in Vietnam', 'Le Thi Hoang Yen; Yasuhisa Tsurumi; Duong Van Hop; Katsuhiko Ando', 'Advances in Microbiology', 2018, '10.4236/aim.2018.84021', 'https://www.scirp.org/journal/paperinformation?paperid=84341', '中文编辑摘要：研究从越南富国国家公园淹没腐烂落叶中分离并描述三个 Ceramothyrium 新无性型。C. exiguum VTCCF-1209/NBRC 111198 在 LCA/PDA 上 25℃培养，形成三辐射状分生孢子；LSU LC360295 与 C. carniolicum 参考序列相似度为 95.23%，ITS 登录号为 LC360298。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2018.84021'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id,
       'Yen 等（2018）从越南富国国家公园淹没腐烂落叶中分离 C. exiguum VTCCF-1209（NBRC 111198），并以 MB824818 描述为新无性型。菌株在 25℃ LCA/PDA 上生长缓慢，7 d 菌落约 10–15 mm；通气 3–4 d 后产生三辐射状分生孢子。主轴通常 5 个细胞、长 50–70 μm、宽 2.0–2.5 μm；侧臂长 25–50 μm、宽 2.0–2.5 μm。LSU LC360295 与 C. carniolicum 参考序列相似度为 95.23%，ITS LC360298 将其置于 C. carniolicum 分支。证据支持分类、培养和形态记录，不代表已验证的农业、医学或工业功能。',
       'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.84021')
WHERE s.slug = 'ceramothyrium-exiguum'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '真菌分类与菌种资源', 'Ceramothyrium exiguum VTCCF-1209 的落叶微真菌分离与形态—分子鉴定',
       '淹没腐烂落叶中的微真菌难以仅凭单一形态特征区分。',
       '通过湿室处理、单孢分离、LCA/PDA 培养、显微形态观察以及 LSU D1/D2 和 ITS 测序进行联合鉴定。',
       '获得 VTCCF-1209/NBRC 111198 保藏记录，建立 MB824818 名称、菌落和三辐射状分生孢子测量数据，并获得 LSU/ITS 分类支持。',
       'research', 'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s WHERE s.slug = 'ceramothyrium-exiguum'
  AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = 'Ceramothyrium exiguum VTCCF-1209 的落叶微真菌分离与形态—分子鉴定');

COMMIT;
