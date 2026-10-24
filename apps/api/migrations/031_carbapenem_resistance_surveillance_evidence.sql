-- 从 Tshikolasony et al. (2026) 补充社区起病感染中的碳青霉烯耐药证据。
-- 大肠杆菌临床分离株与 E. coli K-12 模式菌分开；所有新增记录保持为 draft。
BEGIN;

INSERT INTO species (
    slug, latin_name, chinese_name, organism_type, source_environment,
    safety_level, is_model_organism, summary, status, published_at
)
VALUES
(
    'escherichia-coli',
    'Escherichia coli',
    '大肠杆菌',
    'bacteria',
    '社区起病尿液、脓液和痰液临床标本',
    '待安全审核',
    FALSE,
    '本记录用于保存社区临床分离株的耐药监测证据，与 E. coli K-12 模式菌记录分开。论文报告其在社区起病感染分离株中的亚胺培南和美罗培南耐药率，以及碳青霉烯酶基因检测结果。',
    'draft',
    NULL
),
(
    'citrobacter-freundii',
    'Citrobacter freundii',
    '弗氏柠檬酸杆菌',
    'bacteria',
    '社区起病尿液、脓液和痰液临床标本',
    '待安全审核',
    FALSE,
    '社区临床分离株中的革兰氏阴性条件致病菌。本记录保存其碳青霉烯耐药表型和探索性碳青霉烯酶基因关联证据，不能外推为所有菌株的固有耐药谱。',
    'draft',
    NULL
)
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = EXCLUDED.chinese_name,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, 'common_abbreviation', 'Tshikolasony et al. 2026; DOI: 10.4236/aim.2026.1610026'
FROM (VALUES
    ('escherichia-coli', 'E. coli'),
    ('citrobacter-freundii', 'C. freundii')
) AS v(slug, alias_name)
JOIN species s ON s.slug = v.slug
WHERE NOT EXISTS (
    SELECT 1 FROM species_aliases a
    WHERE a.species_id = s.id AND a.alias_name = v.alias_name
);

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id, 'MacConkey agar, mannitol-salt agar, or blood agar', 35, 37,
       'aerobic', '18–24 h',
       '本论文的社区临床分离株检测流程；菌种特异性最佳培养条件需结合标准实验室方法复核。分子检测前部分菌株保存在 −20℃或 −80℃甘油肉汤中。来源：Tshikolasony et al. 2026，DOI: 10.4236/aim.2026.1610026。'
FROM species s
WHERE s.slug IN ('escherichia-coli', 'citrobacter-freundii')
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'MacConkey agar, mannitol-salt agar, or blood agar'
        AND c.temperature_min = 35
        AND c.temperature_max = 37
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, curated_level
)
SELECT s.id,
       CASE s.slug
           WHEN 'escherichia-coli' THEN '肠杆菌目细菌；本记录针对社区临床分离株，不等同于 K-12 系谱。'
           ELSE '肠杆菌目革兰氏阴性细菌；本记录来自社区临床分离株。'
       END,
       '本文使用临床分离株；未报告菌株形态学的独立测定结果。',
       '研究采用好氧培养、35–37℃、18–24 h 培养流程，并使用纸片扩散法评价碳青霉烯敏感性。',
       '来自社区起病尿液、脓液和痰液标本；具体生态来源和传播链未在本研究中解析。',
       '可用于耐药监测、碳青霉烯酶基因筛查和项目安全证据链建设。',
       '临床分离株的正式生物安全等级和实验操作要求需按机构规范审核；不能用模式菌记录替代。',
       'paper-derived-draft'
FROM species s
WHERE s.slug IN ('escherichia-coli', 'citrobacter-freundii')
  AND NOT EXISTS (SELECT 1 FROM species_profiles p WHERE p.species_id = s.id);

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Phenotypic and Molecular Profiles of Carbapenem Resistance in Community Infections in the Southern Democratic Republic of Congo',
    'Hichika Tshikolasony; Kimuni Kamona; Ilunga Eric Kasamba',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.1610026',
    'https://doi.org/10.4236/aim.2026.1610026',
    '中文编辑摘要：研究回顾性分析刚果民主共和国南部 272 株社区起病感染非重复细菌分离株。尿液、脓液和痰液分别占 77.9%、14.7% 和 7.4%；大肠杆菌占 41.2%。亚胺培南和美罗培南总体耐药率分别为 16.9% 和 8.1%。46 株亚胺培南耐药分离株中，blaNDM、blaOXA-48-like、blaKPC、blaVIM 和 blaIMP 检出率分别为 39.1%、26.1%、15.2%、10.9% 和 4.3%。P. aeruginosa 与 blaVIM 的关联为探索性二变量结果，不应解释为独立因果关系。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2026.1610026')
);

INSERT INTO evidences (
    species_id, literature_id, conclusion, evidence_level, evidence_score
)
SELECT s.id, l.id,
       CASE s.slug
           WHEN 'escherichia-coli' THEN
               '本研究纳入 112 株社区起病感染大肠杆菌临床分离株；其中 9 株对亚胺培南耐药（8.0%），8 株对美罗培南耐药（7.1%）。在 46 株亚胺培南耐药分离株的总体 PCR 检测中，blaNDM、blaOXA-48-like、blaKPC、blaVIM 和 blaIMP 的检出率分别为 39.1%、26.1%、15.2%、10.9% 和 4.3%；这些基因比例不是大肠杆菌单一物种的分层比例。E. coli 临床分离株证据不能并入 E. coli K-12 模式菌记录。'
           WHEN 'pseudomonas-aeruginosa' THEN
               '本研究纳入 34 株社区起病感染铜绿假单胞菌临床分离株；其中 8 株对亚胺培南耐药（23.5%），5 株对美罗培南耐药（14.7%）。P. aeruginosa 与 blaVIM 的探索性二变量关联为 OR 4.20（95% CI 1.10–16.0，p=0.03）；该结果不能解释为独立危险因素或因果关系。研究只检测 5 类碳青霉烯酶基因，PCR 阳性也不等同于基因表达或克隆传播。'
           ELSE
               '本研究纳入 19 株社区起病感染弗氏柠檬酸杆菌临床分离株；其中 4 株对亚胺培南耐药（21.1%），3 株对美罗培南耐药（15.8%）。菌种与 blaOXA-48 的探索性关联为 OR 3.10（95% CI 0.85–11.2，p=0.08），与 blaNDM 的关联为 OR 1.20（95% CI 0.25–5.60，p=0.80）；两者均未达到统计学显著性。'
       END,
       'medium',
       76
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.1610026')
WHERE s.slug IN ('escherichia-coli', 'pseudomonas-aeruginosa', 'citrobacter-freundii')
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id
  );

COMMIT;
