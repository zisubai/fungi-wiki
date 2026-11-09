-- 从 Mathur et al. (2024) 补充 Lentinus squarrosulus AF5 的偶氮染料脱色、降解和毒性评估证据。
-- 本轮只添加 L. squarrosulus AF5，不将同文中的植物、染料或参考文献菌株写入项目。
-- 结果来自受控摇瓶和体外毒性实验，不能直接外推为现场废水处理或已注册工艺。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae',
    'Lentinus', 'squarrosulus',
    'Fungi; Basidiomycota; Agaricomycetes; Polyporales; Polyporaceae; Lentinus; Lentinus squarrosulus',
    'Mathur et al. 2024; DOI: 10.4236/aim.2024.142011'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Agaricomycetes; Polyporales; Polyporaceae; Lentinus; Lentinus squarrosulus'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'lentinus-squarrosulus',
    'Lentinus squarrosulus',
    NULL,
    t.id,
    'AF5',
    'fungi',
    '印度北阿坎德邦 Roorkee 及周边染料工业废水排放相关地点',
    '待安全审核',
    FALSE,
    'Lentinus squarrosulus AF5 是从印度 Roorkee 染料工业废水影响区域分离的真菌菌株。研究在 Kirk 培养基中评价其对 Amido Black 10B、Reactive Black 5 和 Reactive Blue 160 的脱色与降解；72 h 后脱色率约为 70%、88% 和 93%。HPLC、FTIR 和 1H NMR 支持染料结构被破坏并形成较低分子量中间产物；植物种子萌发和 HaCaT 细胞试验显示，测试条件下的降解产物毒性低于原染料混合物。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Agaricomycetes; Polyporales; Polyporaceae; Lentinus; Lentinus squarrosulus'
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name),
    taxonomy_id = EXCLUDED.taxonomy_id,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, v.alias_type, 'Mathur et al. 2024; DOI: 10.4236/aim.2024.142011'
FROM species s
CROSS JOIN (VALUES
    ('AF5', 'strain'),
    ('L. squarrosulus AF5', 'strain')
) AS v(alias_name, alias_type)
WHERE s.slug = 'lentinus-squarrosulus'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 AF5 在 Kirk 培养基中可使 Amido Black 10B、Reactive Black 5 和 Reactive Blue 160 脱色，并由 HPLC、FTIR 和 1H NMR 观察到染料峰下降、偶氮键相关信号变化及降解中间产物；降解产物在所测种子萌发和 HaCaT 细胞体系中未表现出与原染料混合物相同的抑制性。',
       'medium',
       '摇瓶培养、UV-Vis、HPLC、FTIR、1H NMR、种子萌发/幼苗生长和 HaCaT-MTT 细胞活力试验',
       '受控水相培养和纺织染料生物修复筛选环境',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
WHERE s.slug = 'lentinus-squarrosulus'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id,
       'Kirk 培养基 + Amido Black 10B / Reactive Black 5 / Reactive Blue 160',
       30, 30,
       '好氧摇瓶，200 rpm',
       '先培养 48 h，再加入染料并继续 72 h',
       '染料或染料混合物终浓度为 500 mg·L−1；菌株在 PDA 上维持。研究对上清液进行离心、乙醚萃取和光谱/色谱分析。'
FROM species s
WHERE s.slug = 'lentinus-squarrosulus'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'Kirk 培养基 + Amido Black 10B / Reactive Black 5 / Reactive Blue 160'
        AND c.temperature_min = 30
        AND c.temperature_max = 30
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、担子菌门、Agaricomycetes、Polyporales、Polyporaceae、Lentinus 属；本条目按论文中的 Lentinus squarrosulus AF5 记录。',
       '本文重点为染料降解和毒性评估，未给出 AF5 的独立菌落、菌丝或子实体形态测定；不能据本文补写形态学特征。',
       '在 Kirk 培养基中生长 48 h 后加入 500 mg·L−1 染料，30℃、200 rpm 继续培养 72 h；上清液中的染料峰和光谱信号随培养发生变化。',
       '菌株 AF5 分离自印度 Roorkee 染料工业废水排放相关地点；研究对象为纺织偶氮染料水相污染的受控降解。',
       '适用于纺织染料脱色、真菌生物修复筛选、降解中间产物分析和降解产物毒性评价。',
       '论文结果来自摇瓶和体外毒性实验；降解产物在特定种子和 HaCaT 体系中毒性较低，不等于所有污染物、环境条件或现场工艺均安全。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'lentinus-squarrosulus'
ON CONFLICT (species_id) DO UPDATE SET
    taxonomy_summary = EXCLUDED.taxonomy_summary,
    morphology = EXCLUDED.morphology,
    physiology = EXCLUDED.physiology,
    ecology = EXCLUDED.ecology,
    research_value = EXCLUDED.research_value,
    safety_notes = EXCLUDED.safety_notes,
    genome_url = EXCLUDED.genome_url,
    curated_level = EXCLUDED.curated_level,
    updated_at = NOW();

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Bioremediation of Textile Azo Dyes Amido Black 10B, Reactive Black 5, Reactive Blue 160 by Lentinus squarrosulus AF5 and Assessment of Toxicity of the Degraded Metabolites',
    'Anshu Mathur; Chandrachur Ghosh; Partha Roy; Ramasare Prasad; Rajesh Pratap Singh',
    'Advances in Microbiology',
    2024,
    '10.4236/aim.2024.142011',
    'https://www.scirp.org/journal/paperinformation?paperid=131488',
    '中文编辑摘要：研究评价 Lentinus squarrosulus AF5 对纺织偶氮染料 Amido Black 10B、Reactive Black 5 和 Reactive Blue 160 的脱色与降解能力，72 h 后脱色率约为 70%、88% 和 93%。UV-Vis、HPLC、FTIR 和 1H NMR 结果支持染料发生降解。染料混合物抑制瓜尔豆和小麦种子萌发，而降解产物在测试条件下不抑制萌发；对 HaCaT 细胞，染料混合物降低细胞活力，降解产物处理后细胞活力约为 100%。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2024.142011')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Mathur 等（2024）从印度 Roorkee 染料工业废水排放相关地点分离 Lentinus squarrosulus AF5，在 Kirk 培养基中培养 48 h 后加入 500 mg·L−1 的 Amido Black 10B、Reactive Black 5 和 Reactive Blue 160，并在 30℃、200 rpm 下继续培养 72 h。研究报告 72 h 后三种染料的脱色率约分别为 70%、88% 和 93%。UV-Vis、HPLC、FTIR 和 1H NMR 显示原染料峰下降、偶氮键及芳香结构相关信号变化，并出现新的中间产物信号。小麦种子在 500 mg·L−1 染料混合物下萌发率为 60%，瓜尔豆为 80%；72 h 降解产物处理下两者萌发率均为 100%。HaCaT 细胞在 70–200 μg·mL−1 染料混合物下活力约下降至 61%–40%，降解产物仅引起轻微变化；染料混合物 IC50 约为 110 μg·mL−1。该证据支持 AF5 的偶氮染料降解和特定体系下的降解产物低毒性，不等同于现场废水处理效果。',
       'high',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'biodegradation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.142011')
WHERE s.slug = 'lentinus-squarrosulus'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '环境生物技术',
       'Lentinus squarrosulus AF5 纺织偶氮染料脱色与降解筛选',
       '纺织废水中的偶氮染料具有颜色稳定、难降解和潜在生态毒性，需要同时考察脱色、化学结构变化及降解产物毒性。',
       '采用 AF5 摇瓶培养，结合 UV-Vis、HPLC、FTIR 和 1H NMR 分析染料降解，并用小麦/瓜尔豆萌发和 HaCaT-MTT 试验评价降解产物毒性。',
       'RB160、RB5 和 AB10B 的脱色率约为 93%、88% 和 70%；72 h 降解产物在所测植物种子和 HaCaT 体系中抑制性较低。仍需开展酶学机制、连续反应器、真实废水和长期生态安全验证。',
       'research',
       'Mathur et al. 2024; DOI: 10.4236/aim.2024.142011'
FROM species s
WHERE s.slug = 'lentinus-squarrosulus'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Lentinus squarrosulus AF5 纺织偶氮染料脱色与降解筛选'
  );

COMMIT;
