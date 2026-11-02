-- 从 Balamou et al. (2026) 补充几内亚金迪亚地区医院化脓性感染的病原菌分布证据。
-- 原文粘贴文本未包含完整图表原始数据，因此仅写入明确报告的数量，其余保持为检出/关联证据。
BEGIN;

INSERT INTO species (
    slug, latin_name, chinese_name, organism_type, source_environment,
    safety_level, is_model_organism, summary, status, published_at
)
VALUES
('staphylococcus-aureus', 'Staphylococcus aureus', '金黄色葡萄球菌', 'bacteria', '医院化脓性伤口和脓液标本', '待安全审核', FALSE, '金迪亚地区医院化脓性感染中检出率最高的细菌；本论文报告 944 株，占全部 4293 份脓液标本的 22%，并在普通内科和普通外科均有分布。', 'draft', NULL),
('streptococcus-agalactiae', 'Streptococcus agalactiae', '无乳链球菌', 'bacteria', '医院化脓性伤口和产科标本', '待安全审核', FALSE, '本论文报告其在化脓性感染标本中检出，并仅从女性患者中分离到；当前粘贴文本未提供完整数量。', 'draft', NULL),
('streptococcus-pyogenes', 'Streptococcus pyogenes', '化脓性链球菌', 'bacteria', '医院化脓性伤口和产科标本', '待安全审核', FALSE, '本论文报告其在化脓性感染标本中检出，并仅从女性患者中分离到；当前粘贴文本未提供完整数量。', 'draft', NULL),
('proteus-mirabilis', 'Proteus mirabilis', '奇异变形杆菌', 'bacteria', '医院化脓性伤口和产科标本', '待安全审核', FALSE, '本论文报告其与产科化脓性感染相关；当前粘贴文本未提供完整数量。', 'draft', NULL),
('proteus-vulgaris', 'Proteus vulgaris', '普通变形杆菌', 'bacteria', '医院化脓性伤口和产科标本', '待安全审核', FALSE, '本论文报告 84 株，占全部 4293 份脓液标本的 2%，并将其列为检出比例最低的菌种。', 'draft', NULL)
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
SELECT s.id, v.alias_name, 'common_abbreviation', 'Balamou et al. 2026; DOI: 10.4236/aim.2026.169024'
FROM (VALUES
    ('staphylococcus-aureus', 'S. aureus'),
    ('streptococcus-agalactiae', 'S. agalactiae'),
    ('streptococcus-pyogenes', 'S. pyogenes'),
    ('proteus-mirabilis', 'P. mirabilis'),
    ('proteus-vulgaris', 'P. vulgaris')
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
SELECT s.id, 'MacConkey agar, Chapman agar, Cetrimide agar, or nutrient agar', 37, 37,
       'not specified', '24 h',
       '化脓性脓液标本使用无菌拭子采集，室温 1 h 30 min 内送达；API 20 NE、Api Staph、Api Strep 和 API 20E 用于鉴定。该条件来自医院化脓性感染研究，不代表所有菌株的最佳培养条件。来源：Balamou et al. 2026，DOI: 10.4236/aim.2026.169024。'
FROM species s
WHERE s.slug IN ('escherichia-coli', 'pseudomonas-aeruginosa', 'klebsiella-pneumoniae', 'staphylococcus-aureus', 'streptococcus-agalactiae', 'streptococcus-pyogenes', 'proteus-mirabilis', 'proteus-vulgaris')
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'MacConkey agar, Chapman agar, Cetrimide agar, or nutrient agar'
        AND c.temperature_min = 37
        AND c.temperature_max = 37
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, curated_level
)
SELECT s.id,
       '医院化脓性感染研究中的细菌记录；本文未提供完整分类路径。',
       '本文基于脓液培养和商业生化鉴定，未报告独立形态学测定。',
       '研究采用 37℃、24 h 培养，按菌群使用选择性培养基和 API 鉴定系统。',
       '来自金迪亚地区医院普通外科、产科和普通内科的化脓性标本。',
       '可用于本地化脓性感染病原体监测和医院科室分布证据。',
       '临床病原体记录；正式生物安全等级和实验操作要求需按机构规范审核。',
       'paper-derived-draft'
FROM species s
WHERE s.slug IN ('staphylococcus-aureus', 'streptococcus-agalactiae', 'streptococcus-pyogenes', 'proteus-mirabilis', 'proteus-vulgaris')
  AND NOT EXISTS (SELECT 1 FROM species_profiles p WHERE p.species_id = s.id);

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Identification and Distribution of Pathogenic Bacteria Isolated from Suppurative Infections at Kindia Regional Hospital in Guinea',
    'Ouo-Ouo Balamou et al.',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.169024',
    'https://doi.org/10.4236/aim.2026.169024',
    '中文编辑摘要：研究于 2022 年 12 月至 2025 年 12 月分析几内亚金迪亚地区医院 4293 份化脓性标本。53% 标本检出病原体，金黄色葡萄球菌最常见（944 株，22%），其次为大肠杆菌（430 株，10%）；普通变形杆菌 84 株（2%）。产科主要关联大肠杆菌、肺炎克雷伯菌、铜绿假单胞菌、链球菌和变形杆菌；普通内科和普通外科共同检出金黄色葡萄球菌。本文未提供药敏数据。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2026.169024')
);

INSERT INTO evidences (
    species_id, literature_id, conclusion, evidence_level, evidence_score
)
SELECT s.id, l.id,
       CASE s.slug
           WHEN 'staphylococcus-aureus' THEN 'Balamou 等（2026）分析金迪亚地区医院 4293 份化脓性标本，检出金黄色葡萄球菌 944 株，占全部标本 22%，为研究中最常见菌种。金黄色葡萄球菌在普通内科和普通外科均有分布。该研究为培养鉴定和病原体分布证据，不包含药敏结果。'
           WHEN 'escherichia-coli' THEN 'Balamou 等（2026）在 4293 份化脓性标本中检出大肠杆菌 430 株，占 10%。大肠杆菌主要与产科病区相关，并与肺炎克雷伯菌、铜绿假单胞菌、无乳链球菌、化脓性链球菌和变形杆菌共同构成产科关联菌群。该研究不应与 E. coli K-12 模式菌记录混同，且未提供药敏数据。'
           WHEN 'pseudomonas-aeruginosa' THEN 'Balamou 等（2026）报告铜绿假单胞菌在化脓性感染标本中检出，主要与产科病区相关，并从男女患者中均有分离。研究使用 Cetrimide 琼脂及 King A 培养基绿脓菌素试验辅助鉴定；当前粘贴文本未提供该菌种的完整检出数量和药敏结果。'
           WHEN 'klebsiella-pneumoniae' THEN 'Balamou 等（2026）报告肺炎克雷伯菌在化脓性感染标本中检出，主要与产科病区相关；当前粘贴文本未提供该菌种的完整检出数量和药敏结果。'
           WHEN 'streptococcus-agalactiae' THEN 'Balamou 等（2026）报告无乳链球菌在化脓性感染标本中检出，并仅从女性患者中分离到；当前粘贴文本未提供完整检出数量。该观察可能与妇科和产科感染场景有关，但不能据此推断因果关系。'
           WHEN 'streptococcus-pyogenes' THEN 'Balamou 等（2026）报告化脓性链球菌在化脓性感染标本中检出，并仅从女性患者中分离到；当前粘贴文本未提供完整检出数量。该观察可能与妇科和产科感染场景有关，但不能据此推断因果关系。'
           WHEN 'proteus-mirabilis' THEN 'Balamou 等（2026）报告奇异变形杆菌在化脓性感染标本中检出，主要与产科病区相关；当前粘贴文本未提供完整检出数量和药敏结果。'
           ELSE 'Balamou 等（2026）在 4293 份化脓性标本中检出普通变形杆菌 84 株，占全部标本 2%，为研究中比例最低的明确报告菌种之一；该菌主要与产科病区相关。本文未提供药敏结果。'
       END,
       'medium',
       72
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.169024')
WHERE s.slug IN ('staphylococcus-aureus', 'escherichia-coli', 'pseudomonas-aeruginosa', 'klebsiella-pneumoniae', 'streptococcus-agalactiae', 'streptococcus-pyogenes', 'proteus-mirabilis', 'proteus-vulgaris')
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id
  );

COMMIT;
