-- 从 Doolotkeldieva and Ismailova (2024) 补充吉尔吉斯斯坦
-- Beauveria bassiana Col-2、VT、12K 的培养、内生定殖和杀虫证据。
-- 论文没有给出正式生物安全等级；保留现有目录安全字段，并在档案中标记论文证据边界。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Cordycipitaceae',
    'Beauveria', 'bassiana',
    'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Beauveria; Beauveria bassiana',
    'NCBI Taxonomy 176275; DOI: 10.4236/aim.2024.1410033'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Beauveria; Beauveria bassiana'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'beauveria-bassiana',
    'Beauveria bassiana',
    '球孢白僵菌',
    t.id,
    'Col-2 / VT / 12K',
    'fungi',
    '土壤及死亡昆虫；本文菌株来自吉尔吉斯斯坦楚河州',
    NULL,
    FALSE,
    '吉尔吉斯斯坦本地 Beauveria bassiana 菌株 Col-2、VT 和 12K 兼具昆虫病原与植物内生研究价值。论文比较了大麦、小麦、小米和稻米固态基质的产孢能力，并在豆类、番茄和黄瓜中评价了种子浸泡、土壤灌根和叶面喷施。Col-2 对苹果蚜和温室白粉虱显示可量化的 LC50/LT50 和接触致死结果。',
    'published',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Cordycipitaceae; Beauveria; Beauveria bassiana'
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = COALESCE(species.chinese_name, EXCLUDED.chinese_name),
    taxonomy_id = EXCLUDED.taxonomy_id,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    summary = EXCLUDED.summary,
    status = species.status,
    published_at = species.published_at;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, 'strain', 'Doolotkeldieva and Ismailova 2024; DOI: 10.4236/aim.2024.1410033'
FROM species s
CROSS JOIN (VALUES ('Col-2'), ('VT'), ('12K')) AS v(alias_name)
WHERE s.slug = 'beauveria-bassiana'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 Col-2、VT 和 12K 对苹果蚜（Aphis pomi）及温室白粉虱（Trialeurodes vaporariorum）具有接触杀虫活性。Col-2 的苹果蚜 LC50 为 2.5 × 10^6 conidia/mL、LT50 为 55.49 h；白粉虱 LC50 为 1.8 × 10^6 conidia/mL、LT50 为 62.3 h。',
       'medium',
       '三种孢子浓度接触喷雾、5 d 或 7 d 死亡观察、Probit LC50/LT50 分析及显微镜观察真菌侵染',
       '受控植物保护和害虫生物防治研究环境',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
WHERE s.slug = 'beauveria-bassiana'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '三株菌经种子浸泡、土壤灌根或叶面喷施后可在豆类、番茄和黄瓜组织中定殖，并在实验室条件下促进幼苗生长；最佳接种方式随作物而异。',
       'medium',
       '不同接种方式、植物器官再分离、PDA 培养和形态学确认；幼苗株高比较',
       '设施农业和受控植物内生菌接种研究环境',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'plant-growth-promotion'
WHERE s.slug = 'beauveria-bassiana'
ON CONFLICT (species_id, function_tag_id) DO UPDATE SET
    description = EXCLUDED.description,
    function_strength = EXCLUDED.function_strength,
    verification_method = EXCLUDED.verification_method,
    applicable_environment = EXCLUDED.applicable_environment,
    confidence_score = EXCLUDED.confidence_score;

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    ph_min, ph_max, oxygen_requirement, culture_time, notes
)
SELECT s.id,
       '改良 Czapek 液体培养基预培养；大麦、小麦、小米或稻米固态谷物基质',
       25, 28,
       5.5, 5.6,
       '未明确（摇床预培养；谷物固态培养）',
       '液体预培养 48 h；谷物基质 15 d',
       '改良 Czapek 液体培养基：饲料酵母 15 g、蔗糖 3 g、(NH4)2SO4 3 g、KH2PO4 0.1 g、MgSO4 0.05 g、KCl 0.05 g、ZnSO4 0.002 g、KI 0.003 g、微量 FeSO4，加水至 100 mL；菌株在摇床培养后制备 1 × 10^9 spores/mL 接种液。谷物基质调至 pH 5.5–5.6、湿度 70%，25℃自然昼夜培养 15 d；最终选择小麦和大麦用于生物产品生物量生产，干燥温度 30–31℃。'
FROM species s
WHERE s.slug = 'beauveria-bassiana'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '改良 Czapek 液体培养基预培养；大麦、小麦、小米或稻米固态谷物基质'
        AND c.temperature_min = 25
        AND c.temperature_max = 28
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Sordariomycetes、肉座菌目（Hypocreales）、虫草菌科（Cordycipitaceae）、Beauveria 属。NCBI Taxonomy ID 176275。',
       '本文依据椭圆形分生孢子、菌落形态以及 ITS、部分 18S（SSU rDNA）和 EF1-α 序列进行鉴定；Col-2（KY973650）被归入来自亚洲的 Beauveria bassiana Clade E。',
       '昆虫病原并具有植物内生性；可在谷物固态基质上形成分生孢子，产孢量受菌株和基质影响。论文报告小麦上 VT 为 25 × 10^9 spores/g、Col-2 为 23 × 10^9 spores/g；大麦上 VT 为 23 × 10^9、12K 为 24 × 10^9 spores/g。',
       '菌株 Col-2、VT 和 12K 从吉尔吉斯斯坦楚河州土壤及死亡昆虫中分离；本文在豆类、番茄和黄瓜中评价其内生定殖。',
       '适用于昆虫病原真菌生物防治、低成本固态产孢、植物内生定殖和植物促生研究。',
       '本文未给出正式生物安全等级、非靶标生物完整风险或田间释放评估。实验室死亡率、内生定殖率和幼苗增高不能直接外推为田间防治、食品或人体安全结论；项目保留菌株级风险审核要求。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=176275',
       'featured'
FROM species s
WHERE s.slug = 'beauveria-bassiana'
ON CONFLICT (species_id) DO UPDATE SET
    taxonomy_summary = EXCLUDED.taxonomy_summary,
    morphology = EXCLUDED.morphology,
    physiology = EXCLUDED.physiology,
    ecology = EXCLUDED.ecology,
    research_value = EXCLUDED.research_value,
    safety_notes = EXCLUDED.safety_notes,
    genome_url = EXCLUDED.genome_url,
    curated_level = CASE WHEN species_profiles.curated_level = 'featured' THEN species_profiles.curated_level ELSE EXCLUDED.curated_level END,
    updated_at = NOW();

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'New Beauveria bassiana Strains from Kyrgyzstan with Endophytic and Insecticidal Activities',
    'Tinatin Doolotkeldieva; Elita Ismailova',
    'Advances in Microbiology',
    2024,
    '10.4236/aim.2024.1410033',
    'https://www.scirp.org/pdf/aim20241410_12272091.pdf',
    '中文编辑摘要：研究评价来自吉尔吉斯斯坦的 Beauveria bassiana 本地菌株 Col-2、VT 和 12K 的昆虫病原与植物内生活性。研究以苹果蚜 Aphis pomi 和温室白粉虱 Trialeurodes vaporariorum 为靶标害虫，以豆类、番茄和黄瓜为植物材料，比较种子浸泡、土壤灌根和叶面喷施。谷物固态培养中，小麦和大麦支持较高产孢量；植物试验中，土壤灌根更适合番茄和黄瓜，种子浸泡对豆类更有效。Col-2 对苹果蚜和白粉虱的 LC50 分别为 2.5 × 10^6 和 1.8 × 10^6 conidia/mL，LT50 分别为 55.49 h 和 62.3 h。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2024.1410033')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Doolotkeldieva 和 Ismailova（2024）研究了吉尔吉斯斯坦楚河州土壤及死亡昆虫来源的 B. bassiana Col-2、VT 和 12K。三株菌在小麦、大麦、小米和稻米固态谷物上培养 15 d；产孢量随菌株和基质变化。小麦上 VT 和 Col-2 分别达到 25 × 10^9 和 23 × 10^9 spores/g，大麦上 VT 和 12K 分别达到 23 × 10^9 和 24 × 10^9 spores/g。苹果蚜接触喷雾中，1 × 10^7 conidia/mL 时总体死亡率达到 63.7% ± 0.95%，Col-2 在 1 × 10^8 conidia/mL、5 d 时达到 76.7% ± 0.95%；温室白粉虱在 1 × 10^8 conidia/mL 时，12K、Col-2 和 VT 的死亡率分别为 69.7% ± 0.95%、81.2% ± 0.95% 和 75.2% ± 0.95%。Col-2 的苹果蚜 LC50 为 2.5 × 10^6 conidia/mL、LT50 为 55.49 h；白粉虱 LC50 为 1.8 × 10^6 conidia/mL、LT50 为 62.3 h。该证据支持菌株级实验室生防记录，但不等同于田间防治或非靶标安全结论。',
       'medium',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.1410033')
WHERE s.slug = 'beauveria-bassiana'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '三株 B. bassiana 通过种子浸泡、土壤灌根和叶面喷施接种到豆类、番茄和黄瓜。番茄土壤灌根后根、茎、叶定殖率最高分别达到 73.0% ± 0.15%、67.0% ± 0.2% 和 53.0% ± 0.2%；黄瓜土壤灌根时 Col-2 和 VT 的定殖率接近 80% ± 0.2%，种子浸泡和叶面喷施分别达到 60% ± 0.2% 和 27% ± 0.2%；豆类种子浸泡时总体定殖率接近 85% ± 0.2%，土壤灌根后根、茎、叶分别最高为 62% ± 0.2%、53.0% ± 0.2% 和 47% ± 0.2%。生长试验中，番茄叶面喷施 VT 使茎长比对照增加 4.0–4.5 ± 0.71 cm，黄瓜 12K 增加 2.0 ± 0.31 cm；豆类叶面喷施后 7 d 的增高可达 10.0 ± 0.95 cm。实验使用组织表面消毒、PDA 再分离和形态学观察确认定殖。该证据支持受控条件下的植物内生和促生研究，不代表田间稳定性或产量提升。',
       'medium',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'plant-growth-promotion'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2024.1410033')
WHERE s.slug = 'beauveria-bassiana'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '农业生物技术与植物保护',
       'Beauveria bassiana Col-2/VT/12K 的低成本固态产孢、植物内生接种与害虫生物防治',
       '需要在吉尔吉斯斯坦本地条件下获得可培养、可接种并对吸汁害虫具有活性的昆虫病原真菌，同时优化不同作物的内生接种方式。',
       '以改良 Czapek 液体培养基预培养后接种大麦、小麦、小米或稻米固态基质；再通过种子浸泡、土壤灌根或叶面喷施接种豆类、番茄和黄瓜，并以 Col-2、VT 和 12K 对苹果蚜及温室白粉虱开展接触喷雾试验。',
       '小麦和大麦支持较高产孢量；番茄和黄瓜更适合土壤灌根，豆类更适合种子浸泡。Col-2 对白粉虱在 1 × 10^8 conidia/mL 时死亡率为 81.2% ± 0.95%，并具有已报告的 LC50/LT50。',
       'research',
       'Doolotkeldieva and Ismailova 2024; DOI: 10.4236/aim.2024.1410033'
FROM species s
WHERE s.slug = 'beauveria-bassiana'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Beauveria bassiana Col-2/VT/12K 的低成本固态产孢、植物内生接种与害虫生物防治'
  );

COMMIT;
