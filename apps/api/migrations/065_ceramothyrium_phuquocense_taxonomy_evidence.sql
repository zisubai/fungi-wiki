-- 从 Yen et al. (2018) 补充 Ceramothyrium phuquocense VTCCF-1206 的分类、培养和形态证据。
-- 原文给出的 MycoBank 编号为 MB424823；项目保留原文编号并标记需复核，不自行改写。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Chaetothyriales', 'Chaetothyriaceae', 'Ceramothyrium', 'phuquocense',
       'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium phuquocense',
       'Yen et al. 2018; DOI: 10.4236/aim.2018.84021; paper MycoBank no. MB424823 (需复核)'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium phuquocense');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'ceramothyrium-phuquocense', 'Ceramothyrium phuquocense', NULL, t.id,
       'VTCCF-1206 / NBRC 111197', 'fungi', '越南坚江省富国国家公园淹没腐烂阔叶树落叶；2011 年 11 月采集', '待安全审核', FALSE,
       'Ceramothyrium phuquocense 是从越南富国国家公园淹没腐烂落叶中分离并描述的新无性型真菌。菌株 VTCCF-1206（NBRC 111197）在 LCA/PDA 上菌落深灰色、扭曲，常规培养基上不产孢；浸水 3–4 d 后容易产孢。分生孢子为浅橄榄色三辐射状结构，主轴最多 10 个细胞，长 95–125 μm，侧臂长约 50–80 μm。论文给出的 MycoBank 编号为 MB424823，需进一步核对。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium phuquocense'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s CROSS JOIN (VALUES ('VTCCF-1206', 'strain'), ('NBRC 111197', 'culture-collection'), ('VTCC-F-H-1206', 'culture-collection'), ('MB424823', 'paper-mycobank-number')) AS v(alias_name, alias_type)
WHERE s.slug = 'ceramothyrium-phuquocense'
  AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, '低营养碳琼脂（LCA）、马铃薯胡萝卜琼脂（PCA）和马铃薯葡萄糖琼脂（PDA）', 25, 25,
       '浸水诱导产孢', '菌落 7 d；浸水 3–4 d 产孢',
       '落叶湿室处理 3–10 d 后切片置于 LCA，使用显微操作器进行单孢分离获得纯培养。C. phuquocense 在常规培养基上不产孢，浸水 3–4 d 后容易形成分生孢子。'
FROM species s WHERE s.slug = 'ceramothyrium-phuquocense'
  AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name LIKE '低营养碳琼脂（LCA）、马铃薯胡萝卜琼脂%');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id,
       '真菌界、子囊菌门、Eurotiomycetes、Chaetothyriales、Chaetothyriaceae、Ceramothyrium 属；论文原文给出的 MycoBank 编号为 MB424823，需复核。LSU 登录号 LC360294，ITS 登录号 LC360297。',
       '菌落深灰色，菌丝在琼脂中生长并扭曲，气生菌丝很少。无分生孢子梗，产孢细胞间生于菌丝。分生孢子浅橄榄色、三辐射状，细胞在隔膜处收缩，呈串珠或香肠链样。主轴最多 10 个细胞，长 95–125 μm、宽 2.5–2.7 μm；侧臂具约 5–6 个隔膜，长约 50–80 μm、宽 2.5–2.7 μm。',
       '常规 LCA/PDA 培养不产孢，浸水 3–4 d 后产孢；分子分析使用 25℃麦芽提取物琼脂培养 10 d 的菌落小块，扩增 LSU D1/D2 和 ITS。',
       '适用于水生/落叶微真菌的分离、形态比较、菌种保藏和多标记分子鉴定；其浸水诱导产孢现象可用于实验室形态观察。',
       '论文未报告人体或动物致病性、正式生物安全等级、环境释放风险或工业功能；MycoBank 编号存在待核对项，条目保持 draft 和待安全审核。',
       'https://www.ncbi.nlm.nih.gov/nuccore/LC360294', 'paper-derived-draft'
FROM species s WHERE s.slug = 'ceramothyrium-phuquocense'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Three New Anamorph of Ceramothyrium from Fallen Leaves in Vietnam', 'Le Thi Hoang Yen; Yasuhisa Tsurumi; Duong Van Hop; Katsuhiko Ando', 'Advances in Microbiology', 2018, '10.4236/aim.2018.84021', 'https://www.scirp.org/journal/paperinformation?paperid=84341', '中文编辑摘要：研究从越南富国国家公园淹没腐烂落叶中分离并描述三个 Ceramothyrium 新无性型。C. phuquocense VTCCF-1206/NBRC 111197 在浸水 3–4 d 后形成三辐射状分生孢子；LSU LC360294 与 C. carniolicum 参考序列相似度为 96.68%，ITS 登录号为 LC360297。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2018.84021'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id,
       'Yen 等（2018）从越南富国国家公园淹没腐烂落叶中分离 C. phuquocense VTCCF-1206（NBRC 111197）。该菌在常规培养基上不产孢，浸水 3–4 d 后易产孢；三辐射状分生孢子主轴最多 10 个细胞，长 95–125 μm、宽 2.5–2.7 μm，侧臂长约 50–80 μm。LSU LC360294 与 C. carniolicum 参考序列相似度为 96.68%，ITS LC360297 将其置于 C. carniolicum 分支。论文给出的 MycoBank 编号为 MB424823，项目保留该原文值并标记需复核。证据支持分类、培养和形态记录，不代表已验证的农业、医学或工业功能。',
       'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.84021')
WHERE s.slug = 'ceramothyrium-phuquocense'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '真菌分类与菌种资源', 'Ceramothyrium phuquocense VTCCF-1206 的浸水诱导产孢与形态—分子鉴定',
       '常规培养条件下不产孢会限制落叶微真菌的形态鉴定和比较。',
       '通过湿室处理、单孢分离、LCA/PDA 培养及浸水诱导产孢，结合三辐射状分生孢子测量和 LSU/ITS 测序进行鉴定。',
       '建立 VTCCF-1206/NBRC 111197 保藏记录，记录浸水 3–4 d 产孢条件、主轴和侧臂尺寸，并获得 LSU/ITS 分类支持；MycoBank 编号仍需复核。',
       'research', 'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s WHERE s.slug = 'ceramothyrium-phuquocense'
  AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = 'Ceramothyrium phuquocense VTCCF-1206 的浸水诱导产孢与形态—分子鉴定');

COMMIT;
