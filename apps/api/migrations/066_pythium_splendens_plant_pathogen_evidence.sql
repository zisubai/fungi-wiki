-- 从 Lestari et al. (2013) 补充苹果根际 Pythium splendens 分离株的分子鉴定证据。
-- 论文称其为 pathogenic fungi；按 NCBI 当前记录，Pythium splendens 的接受名为 Globisporangium splendens，属于卵菌类群而非真正真菌。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES ('植物病原', 'plant-pathogen', '导致植物病害并可用于植物病原诊断、抗性筛选和病害控制研究。', 25)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Stramenopiles', 'Oomycota', 'Peronosporomycetes', 'Pythiales', 'Pythiaceae', 'Globisporangium', 'splendens',
       'Eukaryota; Stramenopiles; Oomycota; Peronosporomycetes; Pythiales; Pythiaceae; Globisporangium; Globisporangium splendens (syn. Pythium splendens)',
       'NCBI Taxonomy 82926; synonym Pythium splendens; Lestari et al. 2013, DOI: 10.4236/aim.2013.31011'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Eukaryota; Stramenopiles; Oomycota; Peronosporomycetes; Pythiales; Pythiaceae; Globisporangium; Globisporangium splendens (syn. Pythium splendens)');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'pythium-splendens', 'Pythium splendens', 'Pythium splendens 苹果病原卵菌', t.id, 'M1 / M4 / MB1', 'other',
       '印度尼西亚东爪哇 Malang Batu City 苹果树冠下土壤；来自有症状植株周围的土样', '待安全审核', FALSE,
       'Pythium splendens（NCBI 接受名为 Globisporangium splendens）是论文从印度尼西亚 Batu City 苹果树冠下土壤中分离并鉴定的植物病原卵菌。M1、M4 和 MB1 在 V8/Jungle Juice 培养基中 28℃、120 rpm 培养 3 d 后提取 DNA，使用 ITS5/ITS4 扩增约 900 bp 片段。三株与 Pythium splendens 的序列相似度分别为 99.84%、99.67% 和 99.83%；论文没有报告菌株序列登录号，也没有在本文中完成接种回接验证。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Eukaryota; Stramenopiles; Oomycota; Peronosporomycetes; Pythiales; Pythiaceae; Globisporangium; Globisporangium splendens (syn. Pythium splendens)'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Lestari et al. 2013; DOI: 10.4236/aim.2013.31011; NCBI Taxonomy 82926'
FROM species s CROSS JOIN (VALUES ('Globisporangium splendens', 'accepted-name'), ('Pythium splendens', 'paper-name'), ('M1', 'isolate'), ('M4', 'isolate'), ('MB1', 'isolate'), ('卵菌', 'classification-note')) AS v(alias_name, alias_type)
WHERE s.slug = 'pythium-splendens'
  AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_functions (species_id, function_tag_id, description, function_strength, verification_method, applicable_environment, confidence_score)
SELECT s.id, ft.id,
       'M1、M4 和 MB1 来自印度尼西亚 Batu City 苹果树冠下有症状植株周围土壤，ITS5/ITS4 序列与 Pythium splendens 的相似度分别为 99.84%、99.67% 和 99.83%。论文将其作为苹果相关病原真菌报告，但本文未完成 Koch 氏法接种回接；该标签表示植物病原监测和候选病原鉴定，不等同于完成致病性因果验证。',
       'medium', 'ITS5/ITS4 PCR、约 900 bp 测序、ClustalW、MEGA 5.03 最大似然系统发育和序列相似度比较',
       '苹果树根际/土壤病原监测、苹果根腐和苗期病害研究', 82
FROM species s JOIN function_tags ft ON ft.code = 'plant-pathogen'
WHERE s.slug = 'pythium-splendens'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET description = EXCLUDED.description, function_strength = EXCLUDED.function_strength, verification_method = EXCLUDED.verification_method, applicable_environment = EXCLUDED.applicable_environment, confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'V8 Juice Agar / Jungle Juice', 28, 28, '摇床培养，120 rpm', '3 d',
       '每个分离株在 25 ml 培养基中培养 3 d 后收集菌丝体提取 DNA。论文没有给出 pH、培养基配方或菌株保藏编号，不补写未报告数据。'
FROM species s WHERE s.slug = 'pythium-splendens'
  AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'V8 Juice Agar / Jungle Juice');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id,
       '按 NCBI Taxonomy 82926，Pythium splendens 为 Globisporangium splendens 的异名，谱系为 Eukaryota、Stramenopiles、Oomycota、Peronosporomycetes、Pythiales、Pythiaceae、Globisporangium。该项目用论文名称 Pythium splendens 建条目，并将其 organism_type 设为 other。',
       '论文讨论了 Pythium/Phytophthora 样形态：非乳突状孢子囊、未分枝且壁光滑的孢子囊梗，宽约 2.5–5 μm；圆形或卵圆形间生厚垣孢子约 15 μm。图 4 展示 M1、M4、MB1 与 P. splendens 参考形态的孢子囊比较。',
       'M1、M4、MB1 在 V8/Jungle Juice 25 ml 培养基中 28℃、120 rpm 培养 3 d。本文核心鉴定依据为 ITS5/ITS4 序列；M1/M4/MB1 彼此相似度为 99.73%、99.46% 和 99.19%，与 P. splendens 相似度为 99.84%、99.67% 和 99.83%，与 Phytophthora 的相似度低于 76%。',
       '与印度尼西亚 Batu City 苹果树冠下土壤和有症状苹果植株相关；适合苹果根际卵菌监测和植物病原分类研究。',
       '需按植物病原卵菌进行实验室和植物检疫管理。论文中的“病原真菌”是文章表述；按当前分类该生物属于卵菌，不是真正真菌。本文没有完成接种回接或 Koch 氏法因果验证，因此不将其致病力写成已完成验证。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=82926', 'paper-derived-draft'
FROM species s WHERE s.slug = 'pythium-splendens'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Phylogenetic Identification of Pathogenic Fungi from Apple in Batu City, Malang, Indonesia', 'Fitria W. Lestari; Suharjono; Estri L. Arumingtyas', 'Advances in Microbiology', 2013, '10.4236/aim.2013.31011', 'https://www.scirp.org/journal/paperinformation?paperid=29203', '中文编辑摘要：研究从印度尼西亚 Batu City 苹果树冠下土壤中分离 3 株与病害相关的菌株 M1、M4 和 MB1。ITS5/ITS4 扩增和系统发育分析显示，3 株与 Pythium splendens 的相似度分别为 99.84%、99.67% 和 99.83%。项目依据 NCBI 当前分类注明 Pythium splendens 为 Globisporangium splendens 的异名，属于卵菌类群。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2013.31011'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, ft.id, l.id,
       'Lestari 等（2013）从印度尼西亚东爪哇 Malang Batu City 苹果树冠下有症状植株周围土壤中获得 M1、M4 和 MB1。分离株在 V8/Jungle Juice 培养基中 28℃、120 rpm 培养 3 d，提取 DNA 后以 ITS5/ITS4 扩增约 900 bp 片段。M1、M4、MB1 与 Pythium splendens 的序列相似度分别为 99.84%、99.67% 和 99.83%，与 Phytophthora 的相似度低于 76%；三株彼此相似度为 99.73%、99.46% 和 99.19%。证据支持其为 Pythium splendens 候选/近缘分离株和苹果根际植物病原监测对象，但论文未报告菌株序列登录号，也未在本文中完成接种回接或 Koch 氏法验证。',
       'medium', 82
FROM species s JOIN function_tags ft ON ft.code = 'plant-pathogen' JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2013.31011')
WHERE s.slug = 'pythium-splendens'
  AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '植物病理与卵菌分类', '苹果树冠下土壤中 Pythium/Globisporangium 分离株的 ITS 监测',
       '苹果根际土壤中的 Pythium/Phytophthora 样分离株形态相近，需要分子证据区分并建立病害监测候选名单。',
       '从苹果树冠下土壤分离 M1、M4、MB1，在 V8/Jungle Juice 中培养，使用 ITS5/ITS4 测序并进行相似度和最大似然系统发育分析。',
       '3 株均被论文鉴定为 Pythium splendens；项目进一步按 NCBI Taxonomy 82926 标注其为 Globisporangium splendens 异名和卵菌，保留“尚未完成回接致病性验证”的证据边界。',
       'research', 'Lestari et al. 2013; DOI: 10.4236/aim.2013.31011'
FROM species s WHERE s.slug = 'pythium-splendens'
  AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '苹果树冠下土壤中 Pythium/Globisporangium 分离株的 ITS 监测');

COMMIT;
