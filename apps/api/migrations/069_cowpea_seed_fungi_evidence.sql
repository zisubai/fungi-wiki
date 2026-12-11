-- 从 Ouili et al. (2023) 补充布基纳法索豇豆种子上的 3 个未入库真菌种。
-- 本文是种子携带/储藏真菌调查，不把检出率直接写成已完成的致病性或毒素验证。
BEGIN;

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Dothideomycetes', 'Botryosphaeriales', 'Botryosphaeriaceae', 'Macrophomina', 'phaseolina',
       'Fungi; Ascomycota; Dothideomycetes; Botryosphaeriales; Botryosphaeriaceae; Macrophomina; Macrophomina phaseolina',
       'NCBI Taxonomy 35725; Ouili et al. 2023'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Botryosphaeriales; Botryosphaeriaceae; Macrophomina; Macrophomina phaseolina');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Ceratobasidiaceae', 'Rhizoctonia', 'solani',
       'Fungi; Basidiomycota; Agaricomycetes; Cantharellales; Ceratobasidiaceae; Rhizoctonia; Rhizoctonia solani',
       'NCBI Taxonomy 456999; Ouili et al. 2023'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Basidiomycota; Agaricomycetes; Cantharellales; Ceratobasidiaceae; Rhizoctonia; Rhizoctonia solani');

INSERT INTO taxonomies (kingdom, phylum, class_name, order_name, family, genus, species_epithet, full_path, source)
SELECT 'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', 'Aspergillus', 'nidulans',
       'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus nidulans (paper name Emericella nidulans)',
       'NCBI Taxonomy 162425; paper name Emericella nidulans; Ouili et al. 2023'
WHERE NOT EXISTS (SELECT 1 FROM taxonomies WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus nidulans (paper name Emericella nidulans)');

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'macrophomina-phaseolina', 'Macrophomina phaseolina', 'Macrophomina phaseolina（豇豆种子分离株）', t.id, NULL, 'fungi',
       '布基纳法索 3 个农业生态区的豇豆种子；采后和储藏相关样品', '待安全审核', FALSE,
       'Macrophomina phaseolina 是 Ouili 等（2023）在布基纳法索豇豆种子中分离到的种子携带真菌。研究收集 108 份种子样品，用直接接触法检测，在 PDA 上纯化，并以 PDA、MEA 和 CZA 观察形态。M. phaseolina 出现在 93.7% 的受检样品中，感染率范围为 2%–100%；三大农业生态区平均感染率约 44.55%。菌落可由白色转为棕灰或黑色，快速生长并形成黑色、光滑、圆形至长圆形微菌核。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Botryosphaeriales; Botryosphaeriaceae; Macrophomina; Macrophomina phaseolina'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'rhizoctonia-solani', 'Rhizoctonia solani', 'Rhizoctonia solani（豇豆种子分离株）', t.id, NULL, 'fungi',
       '布基纳法索 3 个农业生态区的豇豆种子；采后和储藏相关样品', '待安全审核', FALSE,
       'Rhizoctonia solani 是 Ouili 等（2023）在布基纳法索豇豆种子中记录的种子携带真菌。研究通过表面消毒、直接接触培养、PDA 纯化以及 PDA、MEA、CZA 形态观察进行鉴定。该菌出现在 12.5% 的受检样品中，感染率范围为 2%–16%，三大农业生态区平均感染率约 0.72%。本文未为该种提供独立的序列登录号或单独形态测量。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Basidiomycota; Agaricomycetes; Cantharellales; Ceratobasidiaceae; Rhizoctonia; Rhizoctonia solani'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species (slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
SELECT 'emericella-nidulans', 'Emericella nidulans', 'Emericella nidulans（现名 Aspergillus nidulans；豇豆种子分离株）', t.id, NULL, 'fungi',
       '布基纳法索 3 个农业生态区的豇豆种子；采后和储藏相关样品', '待安全审核', FALSE,
       'Emericella nidulans 是 Ouili 等（2023）在布基纳法索豇豆种子中记录的低频真菌；NCBI 当前记录使用 Aspergillus nidulans。该菌出现在 1.57% 的受检样品中，感染率范围为 2%–4%，三大农业生态区平均感染率约 0.04%。论文将其作为种子真菌进行形态学鉴定并在图 7 展示 PDA、CZA、MEA 和显微形态，但没有为本分离株报告序列登录号或独立菌株编号。',
       'draft', NULL
FROM taxonomies t WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Eurotiales; Aspergillaceae; Aspergillus; Aspergillus nidulans (paper name Emericella nidulans)'
ON CONFLICT (slug) DO UPDATE SET latin_name = EXCLUDED.latin_name, chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name), taxonomy_id = EXCLUDED.taxonomy_id, strain_number = EXCLUDED.strain_number, organism_type = EXCLUDED.organism_type, source_environment = EXCLUDED.source_environment, safety_level = EXCLUDED.safety_level, summary = EXCLUDED.summary, status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END, published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009'
FROM species s CROSS JOIN (VALUES ('cowpea seed isolate', 'source-associated-isolate'), ('豇豆种子携带真菌', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'macrophomina-phaseolina' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009'
FROM species s CROSS JOIN (VALUES ('cowpea seed isolate', 'source-associated-isolate'), ('豇豆种子携带真菌', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'rhizoctonia-solani' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009; NCBI Taxonomy 162425'
FROM species s CROSS JOIN (VALUES ('Aspergillus nidulans', 'current-name'), ('cowpea seed isolate', 'source-associated-isolate'), ('豇豆种子携带真菌', 'ecological-label')) AS v(alias_name, alias_type)
WHERE s.slug = 'emericella-nidulans' AND NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name));

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA', 28, 28, '好氧培养', '初筛 3–5 d；PDA 纯化后 4℃保存；形态观察 7 d', '每份样品随机取 50 粒种子，表面用 1.5% 次氯酸钠处理 2 min，10 粒/皿接种于 Sabouraud 氯霉素琼脂，28℃培养 3–5 d。可见菌丝片段转接 PDA 并连续纯化，纯化菌株在 PDA 上 4℃保存；PDA、MEA 和 CZA 用于菌落和显微形态观察。'
FROM species s WHERE s.slug = 'macrophomina-phaseolina' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA', 28, 28, '好氧培养', '初筛 3–5 d；PDA 纯化后 4℃保存；形态观察 7 d', '按论文的直接接触法从豇豆种子分离，菌落片段在 PDA 上继代纯化；PDA、MEA 和 CZA 用于宏观菌落、菌丝和孢子结构观察。'
FROM species s WHERE s.slug = 'rhizoctonia-solani' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA');

INSERT INTO culture_conditions (species_id, medium_name, temperature_min, temperature_max, oxygen_requirement, culture_time, notes)
SELECT s.id, 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA', 28, 28, '好氧培养', '初筛 3–5 d；PDA 纯化后 4℃保存；形态观察 7 d', '论文图 7 展示该种在 PDA、CZA、MEA 上的菌落和显微图像；本文未提供该分离株的精确培养温度以外的生长动力学。'
FROM species s WHERE s.slug = 'emericella-nidulans' AND NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id = s.id AND c.medium_name = 'Sabouraud 氯霉素琼脂；PDA、MEA 和 CZA');

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、子囊菌门、Dothideomycetes、Botryosphaeriales、Botryosphaeriaceae、Macrophomina；NCBI Taxonomy 35725。', '菌落可由白色转为棕灰或黑色，生长很快；PDA 上表面和背面可呈黑色，CZA 上白黑色、丝状，MEA 上黑色并有棕色色素。显微镜下可见黑色、光滑、圆形至长圆形微菌核。', '论文使用 PDA、MEA 和 CZA 观察菌落与显微形态，纯化菌株在 PDA 上 4℃保存。', '与布基纳法索豇豆种子采后/储藏环境相关；在 108 份种子样品中有 93.7% 的样品检出该菌。', '适用于豇豆种子卫生检测、储藏真菌监测、农业样品真菌形态学和采后损失研究。', '本文是种子携带真菌调查，没有完成该分离株的接种致病性、毒素或非靶标风险验证；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'macrophomina-phaseolina'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '真菌界、担子菌门、Agaricomycetes、Cantharellales、Ceratobasidiaceae、Rhizoctonia；NCBI Taxonomy 456999。', '论文将 R. solani 列为豇豆种子分离种之一，但没有提供该种单独的形态描述、图件或序列登录号；项目按“未报告”保留，避免从其他研究补写形态。', '按论文方法在 Sabouraud 氯霉素琼脂初筛、PDA 纯化，并在 PDA、MEA、CZA 上观察形态；没有报告该分离株的生长动力学。', '与布基纳法索豇豆种子采后/储藏环境相关；在 108 份种子样品中有 12.5% 的样品检出该菌。', '适用于豇豆种子携带真菌调查和后续种子病原验证的候选清单。', '本文只提供种子携带和形态学鉴定结果，没有完成本分离株的接种致病性或种子传播实验；条目保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'rhizoctonia-solani'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO species_profiles (species_id, taxonomy_summary, morphology, physiology, ecology, research_value, safety_notes, genome_url, curated_level)
SELECT s.id, '论文名称为 Emericella nidulans；NCBI Taxonomy 162425 当前记录为 Aspergillus nidulans，谱系为 Fungi、Ascomycota、Eurotiomycetes、Eurotiales、Aspergillaceae、Aspergillus。', '论文 Figure 7 展示 PDA、CZA、MEA 上的菌落正反面及 40×显微图像；正文没有为该分离株给出定量孢子或菌落尺寸。', '按种子直接接触培养、PDA 纯化和 PDA/MEA/CZA 形态观察流程处理；本文没有给出该分离株的分子登录号。', '与布基纳法索豇豆种子采后/储藏环境相关；在 108 份种子样品中有 1.57% 的样品检出该菌。', '适用于种子真菌多样性和低频储藏真菌监测；现名/旧名对应关系可作为数据清洗示例。', 'Aspergillus nidulans 的一般生物学风险不能直接由本篇低频种子检出结果推断；本条目不添加毒素、致病性或工业功能结论，保持 draft。', NULL, 'paper-derived-draft'
FROM species s WHERE s.slug = 'emericella-nidulans'
ON CONFLICT (species_id) DO UPDATE SET taxonomy_summary = EXCLUDED.taxonomy_summary, morphology = EXCLUDED.morphology, physiology = EXCLUDED.physiology, ecology = EXCLUDED.ecology, research_value = EXCLUDED.research_value, safety_notes = EXCLUDED.safety_notes, genome_url = EXCLUDED.genome_url, curated_level = EXCLUDED.curated_level, updated_at = NOW();

INSERT INTO literatures (title, authors, journal, publication_year, doi, source_url, abstract, source_type)
SELECT 'Post-Harvest Fungi Associated with Cowpea (Vigna unguiculata L. Walp.) Seeds Produced in Burkina Faso', 'Amidou S. Ouili; Ynoussa Maiga; Mahamadi Nikiema; Souleymane Bissiri; Yérobessor Dabiré; Illiassou Mogmenga; Cheik Omar Tidiane Compaore; Aboubakar Sidiki Ouattara', 'Advances in Microbiology', 2023, '10.4236/aim.2023.133009', 'https://www.scirp.org/journal/paperinformation?paperid=124030', '中文编辑摘要：研究从布基纳法索三个农业生态区收集 108 份豇豆种子样品，采用直接接触法、PDA 纯化以及 PDA/MEA/CZA 形态学观察，记录 10 个种。Macrophomina phaseolina、Rhizoctonia solani 和 Emericella nidulans 分别出现在 93.7%、12.5% 和 1.57% 的受检样品中。研究用于种子卫生和采后真菌监测，未完成这些分离株的独立致病性、毒素或分子登录号验证。', 'paper'
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2023.133009'));

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Ouili 等（2023）从布基纳法索三个农业生态区的 108 份豇豆种子样品中记录 M. phaseolina。该菌出现在 93.7% 的受检样品中，感染率范围为 2%–100%，三大区域平均感染率约 44.55%。研究使用 Sabouraud 氯霉素琼脂初筛、PDA 纯化及 PDA/MEA/CZA 形态观察；菌落快速生长并形成黑色微菌核。证据支持种子携带和采后真菌监测，不等同于本分离株已完成致病性或毒素验证。', 'medium', 78
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2023.133009') WHERE s.slug = 'macrophomina-phaseolina' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Ouili 等（2023）在布基纳法索豇豆种子中记录 R. solani。该菌出现在 12.5% 的受检样品中，感染率范围为 2%–16%，三大区域平均感染率约 0.72%。研究通过直接接触培养、PDA 纯化和形态学鉴定进行记录，但没有为该种提供独立的序列登录号、单独形态测量或接种验证。证据支持种子携带真菌调查，不等同于本分离株已完成豇豆致病性证明。', 'medium', 72
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2023.133009') WHERE s.slug = 'rhizoctonia-solani' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO evidences (species_id, function_tag_id, literature_id, conclusion, evidence_level, evidence_score)
SELECT s.id, NULL, l.id, 'Ouili 等（2023）在布基纳法索豇豆种子中记录 Emericella nidulans；NCBI 当前名称为 Aspergillus nidulans。该菌出现在 1.57% 的受检样品中，感染率范围为 2%–4%，三大区域平均感染率约 0.04%。论文 Figure 7 展示了其在 PDA、CZA、MEA 上的形态，但没有报告本分离株的序列登录号或独立菌株编号。证据支持低频种子携带记录，不外推为毒素或致病性结论。', 'medium', 72
FROM species s JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2023.133009') WHERE s.slug = 'emericella-nidulans' AND NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL);

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '粮食安全与植物病理', '豇豆种子采后真菌携带率和储藏风险监测', '豇豆种子在采后和储藏过程中可能携带高频真菌，影响种子卫生和后续发芽/储藏质量。', '对三个农业生态区的种子进行表面处理、直接接触培养、PDA 纯化和 PDA/MEA/CZA 形态鉴定，并按样品和感染率统计。', 'M. phaseolina 在 93.7% 的样品中检出，成为本批次最重要的新增种子携带真菌之一；该研究不等于完成田间致病性或毒素风险评估。', 'research', 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009'
FROM species s WHERE s.slug = 'macrophomina-phaseolina' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '豇豆种子采后真菌携带率和储藏风险监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '粮食安全与植物病理', '豇豆种子采后真菌携带率和储藏风险监测', '低至中频的种子携带真菌可能被常规监测忽略，需要在区域调查中保留其检出记录。', '对布基纳法索 108 份样品采用直接接触培养、PDA 纯化和形态学鉴定，并比较三个农业生态区的检出率。', 'R. solani 在 12.5% 的样品中检出；该数据适合作为后续分子确认和接种实验的候选记录，不代表本分离株已完成豇豆病害因果验证。', 'research', 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009'
FROM species s WHERE s.slug = 'rhizoctonia-solani' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '豇豆种子采后真菌携带率和储藏风险监测');

INSERT INTO application_cases (species_id, industry, scenario, problem, solution, result_summary, maturity_level, source)
SELECT s.id, '粮食安全与植物病理', '豇豆种子低频储藏真菌和分类名称清洗', '低频检出的种子真菌及其旧名/现名对应关系容易在数据库中丢失或混淆。', '保留论文名称 Emericella nidulans，同时以 NCBI 当前名称 Aspergillus nidulans 建立别名和分类映射。', 'E. nidulans 在 1.57% 的样品中检出，论文 Figure 7 提供 PDA/CZA/MEA 形态图；本条目不添加毒素或致病性功能。', 'research', 'Ouili et al. 2023; DOI: 10.4236/aim.2023.133009'
FROM species s WHERE s.slug = 'emericella-nidulans' AND NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id = s.id AND a.scenario = '豇豆种子低频储藏真菌和分类名称清洗');

COMMIT;
