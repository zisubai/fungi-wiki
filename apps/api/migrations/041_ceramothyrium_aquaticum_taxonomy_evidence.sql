-- 从 Yen et al. (2018) 补充 Ceramothyrium aquaticum VTCCF-1210 的培养、形态和分子鉴定证据。
-- 原文同时描述 C. exiguum 和 C. phuquocense；本轮只添加 C. aquaticum，避免一次写入多株菌。
-- 该论文是分类学/培养研究，未给出正式生物安全等级和应用验证，条目保持 draft。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Eurotiomycetes', 'Chaetothyriales', 'Chaetothyriaceae',
    'Ceramothyrium', 'aquaticum',
    'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium aquaticum',
    'Yen et al. 2018; DOI: 10.4236/aim.2018.84021; MycoBank MB824817'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium aquaticum'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'ceramothyrium-aquaticum',
    'Ceramothyrium aquaticum',
    NULL,
    t.id,
    'VTCCF-1210 / NBRC 111199',
    'fungi',
    '越南富国国家公园淹没腐烂阔叶树落叶；2011 年 11 月采集',
    '待安全审核',
    FALSE,
    'Ceramothyrium aquaticum 是从越南富国国家公园淹没腐烂落叶中分离并描述的新无性型真菌。菌株 VTCCF-1210（NBRC 111199）在 25℃的 LCA 和 PDA 上形成深棕色、平展菌落，7 d 直径约 10–15 mm；通气或浸水 3–4 d 后易产生三辐射状、具一条主轴和两条侧臂的分生孢子。ITS 和 LSU D1/D2 序列将该菌归入 Ceramothyrium/Chaetothyriaceae 分支，MycoBank 编号为 MB824817。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Eurotiomycetes; Chaetothyriales; Chaetothyriaceae; Ceramothyrium; Ceramothyrium aquaticum'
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
SELECT s.id, v.alias_name, v.alias_type, 'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s
CROSS JOIN (VALUES
    ('VTCCF-1210', 'strain'),
    ('NBRC 111199', 'culture-collection'),
    ('VTCC-F-EH-1210', 'culture-collection'),
    ('MB824817', 'mycobank')
) AS v(alias_name, alias_type)
WHERE s.slug = 'ceramothyrium-aquaticum'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id,
       '低营养碳琼脂（LCA）和马铃薯葡萄糖琼脂（PDA）',
       25, 25,
       '通气或浸水诱导产孢',
       '菌落 7 d；产孢 3–4 d',
       '落叶在实验室湿室中保存 3–10 d，切成约 1–1.5 × 3–3.5 cm 小片，置于 LCA 表面；用显微操作器挑取单孢获得纯培养。菌株在 25℃的 LCA、PCA 和 PDA 上进行形态观察。C. aquaticum 在 LCA/PDA 上 7 d 菌落直径约 10–15 mm；通气或浸水 3–4 d 后容易产生分生孢子。'
FROM species s
WHERE s.slug = 'ceramothyrium-aquaticum'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '低营养碳琼脂（LCA）和马铃薯葡萄糖琼脂（PDA）'
        AND c.temperature_min = 25
        AND c.temperature_max = 25
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Eurotiomycetes、Chaetothyriales、Chaetothyriaceae、Ceramothyrium 属；论文描述为新无性型物种，MycoBank MB824817。',
       '菌落深棕色、平展；菌丝有色，宽约 2–2.5 μm。无分生孢子梗，产孢细胞间生于菌丝。分生孢子为浅橄榄色、三辐射状，主轴通常 6–8 个细胞、长 70–90 μm（有时达 100 μm）、宽 2.3–2.7 μm；基部生出两条较短侧臂，侧臂长约 30–70 μm、宽 2.5–2.7 μm。',
       '水生/落叶微真菌；孢子在通气或浸水 3–4 d 后易形成。研究使用 LSU D1/D2 和 ITS 区域开展系统发育分析，未报告生理代谢或生物活性实验。',
       '适用于水生落叶微真菌多样性、无性型形态学、纯培养保藏和 ITS/LSU 分子鉴定研究。',
       '论文未给出人体或动物致病性、正式生物安全等级、环境释放风险和应用验证；该条目只作为分类与培养证据，不外推为工业、医学或农业功能菌。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'ceramothyrium-aquaticum'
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
    'Three New Anamorph of Ceramothyrium from Fallen Leaves in Vietnam',
    'Le Thi Hoang Yen; Yasuhisa Tsurumi; Duong Van Hop; Katsuhiko Ando',
    'Advances in Microbiology',
    2018,
    '10.4236/aim.2018.84021',
    'https://www.scirp.org/journal/paperinformation?paperid=84341',
    '中文编辑摘要：研究从越南富国国家公园淹没腐烂落叶中分离并描述 Ceramothyrium aquaticum、C. exiguum 和 C. phuquocense 三个新无性型。研究使用形态学、ITS 和 28S rDNA LSU D1/D2 序列进行鉴定。C. aquaticum 菌株 VTCCF-1210（NBRC 111199）在 LCA 和 PDA 上 25℃培养 7 d 形成直径约 10–15 mm 的深棕色平展菌落，浸水或通气 3–4 d 后产生三辐射状分生孢子；主轴通常长 70–90 μm，侧臂长约 30–70 μm。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2018.84021')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, NULL, l.id,
       'Yen 等（2018）从越南富国国家公园淹没腐烂落叶中分离 Ceramothyrium aquaticum VTCCF-1210（NBRC 111199），并以 MycoBank MB824817 描述为新无性型。菌株在 25℃ LCA 和 PDA 上形成深棕色、平展菌落，7 d 直径约 10–15 mm；菌丝宽约 2–2.5 μm，无分生孢子梗，间生分生孢子细胞产生浅橄榄色三辐射状分生孢子。主轴通常 6–8 个细胞、长 70–90 μm、宽 2.3–2.7 μm；基部两条侧臂长约 30–70 μm、宽 2.5–2.7 μm。LSU D1/D2 序列 LC360296 与 Ceramothyrium carniolicum 参考序列相似度为 97.03%，ITS 序列 LC360299 与 C. aquaticum 所在分支获得 98% bootstrap 支持。该证据支持菌株的分类、培养和形态记录，不代表已验证的农业、医学或工业功能。',
       'medium',
       78
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.84021')
WHERE s.slug = 'ceramothyrium-aquaticum'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id IS NULL
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '真菌分类与菌种资源',
       'Ceramothyrium aquaticum VTCCF-1210 的落叶微真菌分离与形态—分子鉴定',
       '水生腐烂落叶中的微真菌常难以通过单一形态特征准确区分，需要结合纯培养、形态学和多位点序列证据建立可追溯记录。',
       '从湿室处理的落叶中单孢分离纯培养，在 LCA/PDA 上观察菌落和分生孢子，并对 LSU D1/D2 与 ITS 区域测序、比对和系统发育分析。',
       '获得可保藏菌株 VTCCF-1210/NBRC 111199，建立 MB824817 名称记录，明确菌落、孢子主轴和侧臂的量化形态特征，并获得 LSU/ITS 系统发育支持。',
       'research',
       'Yen et al. 2018; DOI: 10.4236/aim.2018.84021'
FROM species s
WHERE s.slug = 'ceramothyrium-aquaticum'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Ceramothyrium aquaticum VTCCF-1210 的落叶微真菌分离与形态—分子鉴定'
  );

COMMIT;
