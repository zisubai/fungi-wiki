-- 从 Diallo et al. (2026) 补充 KES 组血流感染的耐药与 β-内酰胺表型证据。
-- Enterobacter 和 Serratia 保持属级记录，避免把有限的物种级鉴定过度外推。
BEGIN;

INSERT INTO species (
    slug, latin_name, chinese_name, organism_type, source_environment,
    safety_level, is_model_organism, summary, status, published_at
)
VALUES
(
    'klebsiella-pneumoniae',
    'Klebsiella pneumoniae',
    '肺炎克雷伯菌',
    'bacteria',
    '医院血培养；儿科、重症监护和临床血液科等高风险单元',
    '待安全审核',
    FALSE,
    'KES 组重要机会致病菌，能够获得和传播耐药质粒。本记录保存塞内加尔 Dalal Jamm 国家教学医院血流感染分离株的耐药和 β-内酰胺表型证据。',
    'draft',
    NULL
),
(
    'enterobacter-spp',
    'Enterobacter spp.',
    '肠杆菌属',
    'bacteria',
    '医院血培养；儿科、重症监护和临床血液科等高风险单元',
    '待安全审核',
    FALSE,
    'KES 组肠杆菌属临床分离株。本论文中 53 株仅有 10 株完成物种级鉴定并报告为阴沟肠杆菌，其余 43 株保持属级记录，不能直接归为单一物种。',
    'draft',
    NULL
),
(
    'serratia-spp',
    'Serratia spp.',
    '沙雷菌属',
    'bacteria',
    '医院血培养；儿科、重症监护和临床血液科等高风险单元',
    '待安全审核',
    FALSE,
    'KES 组沙雷菌属临床血流感染分离株。本论文纳入 9 株，其中 8 株为黏质沙雷菌、1 株为普利茅斯沙雷菌；耐药结果以属级证据保存。',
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
SELECT s.id, v.alias_name, v.alias_type, 'Diallo et al. 2026; DOI: 10.4236/aim.2026.1610025'
FROM (VALUES
    ('klebsiella-pneumoniae', 'K. pneumoniae', 'common_abbreviation'),
    ('enterobacter-spp', 'Enterobacter cloacae (10/53 isolates)', 'observed_species'),
    ('serratia-spp', 'Serratia marcescens (8/9 isolates)', 'observed_species'),
    ('serratia-spp', 'Serratia plymuthica (1/9 isolates)', 'observed_species')
) AS v(slug, alias_name, alias_type)
JOIN species s ON s.slug = v.slug
WHERE NOT EXISTS (
    SELECT 1 FROM species_aliases a
    WHERE a.species_id = s.id AND a.alias_name = v.alias_name
);

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id, 'Chocolate agar, MacConkey agar, or EMB agar', 35, 37,
       'aerobic', 'blood culture automated incubation; subculture after detection',
       '血液在成人或儿科血培养瓶中使用 BACTEC 或 BACT/ALERT 自动系统培养；阳性后转种。来源：Diallo et al. 2026，DOI: 10.4236/aim.2026.1610025。'
FROM species s
WHERE s.slug IN ('klebsiella-pneumoniae', 'enterobacter-spp', 'serratia-spp')
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'Chocolate agar, MacConkey agar, or EMB agar'
        AND c.temperature_min = 35
        AND c.temperature_max = 37
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, curated_level
)
SELECT s.id,
       CASE s.slug
           WHEN 'klebsiella-pneumoniae' THEN '肠杆菌目革兰氏阴性细菌；本记录针对医院血流感染分离株。'
           WHEN 'enterobacter-spp' THEN '肠杆菌目革兰氏阴性细菌；论文主要提供属级鉴定。'
           ELSE '肠杆菌目革兰氏阴性细菌；论文提供属级鉴定，包含黏质沙雷菌和普利茅斯沙雷菌。'
       END,
       '本文为血培养临床分离株研究，未提供独立形态学测定。',
       '血培养自动化孵育后转种；药敏采用 Vitek 2，必要时辅以纸片扩散法。',
       '医院血流感染相关，病例集中于儿科、重症监护和临床血液科等高风险单元。',
       '可用于血流感染耐药监测、ESBL/AmpC 表型记录和抗菌药物管理证据链。',
       '临床血流感染分离株；正式生物安全等级和实验操作要求需按机构规范审核。',
       'paper-derived-draft'
FROM species s
WHERE s.slug IN ('klebsiella-pneumoniae', 'enterobacter-spp', 'serratia-spp')
  AND NOT EXISTS (SELECT 1 FROM species_profiles p WHERE p.species_id = s.id);

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Bloodstream Infections Caused by Klebsiella-Enterobacter-Serratia Group Enterobacterales at Dalal Jamm National Teaching Hospital (Dakar, Senegal) in 2024: Resistance Profiles and β-Lactam Resistance Phenotypes',
    'Awa Ba Diallo et al.',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.1610025',
    'https://doi.org/10.4236/aim.2026.1610025',
    '中文编辑摘要：研究回顾性分析 2024 年 Dalal Jamm 国家教学医院血培养中的 KES 组肠杆菌目细菌。113 株分离株来自 110 个血培养事件；肺炎克雷伯菌 51 株、肠杆菌属 53 株、沙雷菌属 9 株。第三代头孢菌素非敏感率分别为 94.1%、66.0% 和 33.3%；碳青霉烯非敏感率分别为 20.4%、18.0% 和 22.2%；多重耐药率分别为 94.1%、69.8% 和 22.2%。阿米卡星在 28 株肺炎克雷伯菌中均保持敏感，在 31 株肠杆菌中仅 4 株非敏感。表型为可能的耐药表型，不能替代分子确认。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2026.1610025')
);

INSERT INTO evidences (
    species_id, literature_id, conclusion, evidence_level, evidence_score
)
SELECT s.id, l.id,
       CASE s.slug
           WHEN 'klebsiella-pneumoniae' THEN
               'Diallo 等（2026）在 Dalal Jamm 国家教学医院 2024 年血培养中纳入 51 株肺炎克雷伯菌。第三代头孢菌素非敏感 48/51（94.1%），碳青霉烯非敏感 10/49（20.4%），多重耐药 48/51（94.1%）。可能的 ESBL 型表型 18/51（35.3%），可能的 AmpC ± ESBL 2/51（3.9%），无法分类 18/51（35.3%）。阿米卡星在实际检测的 28 株中均敏感（0% 非敏感）；庆大霉素和妥布霉素非敏感率较高。表型结果受头孢西丁和碳青霉烯检测覆盖不足限制，不能替代分子确证。'
           WHEN 'enterobacter-spp' THEN
               'Diallo 等（2026）在 Dalal Jamm 国家教学医院 2024 年血培养中纳入 53 株肠杆菌属分离株，其中仅 10 株鉴定为阴沟肠杆菌，43 株仅属级鉴定。第三代头孢菌素非敏感 35/53（66.0%），碳青霉烯非敏感 9/50（18.0%），多重耐药 37/53（69.8%）。可能的 AmpC ± ESBL 表型 12/53（22.6%），可能的 ESBL 型表型 4/53（7.5%），无法分类 11/53（20.8%）。阿米卡星非敏感 4/31（12.9%）。属级结果不能直接外推到阴沟肠杆菌复合群的每个物种。'
           ELSE
               'Diallo 等（2026）在 Dalal Jamm 国家教学医院 2024 年血培养中纳入 9 株沙雷菌属分离株，其中 8 株为黏质沙雷菌、1 株为普利茅斯沙雷菌。第三代头孢菌素非敏感 3/9（33.3%），碳青霉烯非敏感 2/9（22.2%），多重耐药 2/9（22.2%），5/9（55.6%）为野生型表型。样本量较小，药物检测分母不一，不能对单一物种或更广泛菌群作稳定推断。'
       END,
       'medium',
       76
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.1610025')
WHERE s.slug IN ('klebsiella-pneumoniae', 'enterobacter-spp', 'serratia-spp')
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id
  );

COMMIT;
