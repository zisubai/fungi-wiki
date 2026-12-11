-- 从 Sepúlveda et al. (2021) 补充 Uropyxis daleae var. socoromensis 的宿主、形态和 LSU 分子鉴定证据。
-- 本条目记录的是植物病原锈菌变种，不将其误写为生防菌或可培养发酵菌。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '植物病原',
    'plant-pathogen',
    '导致植物病害并可用于植物病原诊断、抗性筛选和病害控制研究。',
    25
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Pucciniomycetes', 'Pucciniales',
    'Raveneliaceae', 'Uropyxis', 'daleae var. socoromensis',
    'Fungi; Basidiomycota; Pucciniomycotina; Pucciniomycetes; Pucciniales; Raveneliaceae; Uropyxis; Uropyxis daleae var. socoromensis',
    'Sepúlveda et al. 2021; DOI: 10.4236/aim.2021.116025; NCBI Taxonomy 2094546 for Uropyxis daleae; sequences MG969964, MN337263, MN337264'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Pucciniomycetes; Pucciniales; Raveneliaceae; Uropyxis; Uropyxis daleae var. socoromensis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'uropyxis-daleae-socoromensis',
    'Uropyxis daleae var. socoromensis',
    '索科罗马达利乌罗锈菌变种',
    t.id,
    NULL,
    'fungi',
    '智利北部安第斯山脉 Socoroma 高地；寄生于 Dalea pennellii var. chilensis（retamilla）叶片和茎部；海拔约 3200 m',
    '待安全审核',
    FALSE,
    'Uropyxis daleae var. socoromensis 是 2021 年从智利北部 Socoroma 高地 retamilla（Dalea pennellii var. chilensis）上报道的锈菌变种。研究依据锈斑症状、冬孢子和夏孢子形态，以及 LSU rDNA 的 28S D1/D2 区域序列提出该新变种。病原在叶片和茎部形成深褐至黑色、粉状的冬孢子堆；夏孢子椭圆至倒卵形，22–28 × 20–23 μm，冬孢子双细胞、椭圆至长椭圆形，32–50 × 25–30 μm，每个细胞有 2 个萌发孔。三个 Socoroma 样品的 LSU 序列登录号为 MG969964、MN337263 和 MN337264，与 Uropyxis daleae 参考序列 KY798364 的相似度为 91.20%。该研究支持其作为宿主特异性植物病原锈菌的分类和监测对象，不支持生防、培养发酵或已验证的病害控制应用。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Pucciniomycotina; Pucciniomycetes; Pucciniales; Raveneliaceae; Uropyxis; Uropyxis daleae var. socoromensis'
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
SELECT s.id, v.alias_name, v.alias_type,
       'Sepúlveda et al. 2021; DOI: 10.4236/aim.2021.116025; NCBI Taxonomy 2094546'
FROM species s
CROSS JOIN (VALUES
    ('Uropyxis daleae var. socoromensis', 'paper-variety-name'),
    ('Uropyxis daleae socoromensis', 'abbreviated-variety-name'),
    ('Uropyxis daleae', 'ncbi-parent-name'),
    ('Socoroma rust of Dalea pennellii var. chilensis', 'host-associated-name'),
    ('索科罗马达利乌罗锈菌变种', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'uropyxis-daleae-socoromensis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Uropyxis daleae var. socoromensis 在 Dalea pennellii var. chilensis 叶片和茎部形成锈斑、夏孢子堆和冬孢子堆，研究结合形态学与 LSU rDNA 序列将其提出为 U. daleae 的新变种。该标签用于植物病原诊断、宿主抗性筛选和病害监测，不代表该菌具有生防功能。',
       'high',
       '宿主症状观察、夏孢子/冬孢子显微形态、SEM、LSU rDNA 28S D1/D2 测序、BLASTn 和最大似然系统发育分析',
       '智利北部安第斯高地的 Dalea pennellii var. chilensis 野生种群；植物病害诊断和宿主抗性研究',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
WHERE s.slug = 'uropyxis-daleae-socoromensis'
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
       '不可培养锈菌；直接使用宿主叶片和茎部的锈斑、夏孢子堆和冬孢子堆进行形态与分子分析',
       20.0, 22.0,
       NULL, NULL,
       '专性寄生，依赖活体宿主 Dalea pennellii var. chilensis；论文说明不能在常规培养基上培养',
       '样品于 2017 年 4 月和 6 月采集；样品在实验室处理，部分植株样品于 20–22°C 脱水并保存于标本室',
       '研究地点为智利 Socoroma，18°16′38″S、69°35′28″W，海拔约 3200 m；标本存于 Universidad de Concepción Herbarium，CONC-F 1894。'
FROM species s
WHERE s.slug = 'uropyxis-daleae-socoromensis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name LIKE '不可培养锈菌%'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '按 NCBI 序列记录，MG969964、MN337263 和 MN337264 的 organism 为 Uropyxis daleae，Taxonomy 2094546，谱系为 Fungi、Basidiomycota、Pucciniomycotina、Pucciniomycetes、Pucciniales、Raveneliaceae、Uropyxis。论文依据形态和 LSU rDNA 差异提出 var. socoromensis。',
       '叶片和茎部形成深褐至黑色、粉状、主要位于叶背的锈斑和冬孢子堆；夏孢子堆红褐至棕褐色。夏孢子椭圆至倒卵形，22–28 × 20–23 μm，壁约 2–2.5 μm，具 5–8 个散在萌发孔；冬孢子双细胞、椭圆至长椭圆形，32–50 × 25–30 μm，每个细胞具 2 个萌发孔，柄长约 30–35 μm。论文 Table 1 的部分壁厚单位与正文存在疑似排版/单位冲突，项目保留原始描述并标注该边界。',
       '锈菌为专性寄生，不能在常规培养基上培养；研究使用三个感染植株样品进行 LSU rDNA 扩增和测序。三个序列片段长度为 1446、1456 和 1443 bp，与 Uropyxis daleae KY798364 的相似度为 91.20%。',
       '宿主为智利北部安第斯高地的 Dalea pennellii var. chilensis（retamilla），采样点位于 Socoroma，约 3200 m。作者认为该变种可能与当地宿主植物在原地协同演化，并指出其目前见于野生 retamilla 种群。',
       '适用于安第斯高地植物病原真菌调查、锈菌形态分类、宿主专一性和病害监测研究。现有论文不支持其人工培养、代谢产物生产、生防应用或对其他植物的宿主范围外推。',
       '该条目是植物病原锈菌，可能影响宿主植物健康；论文没有提供对人畜致病性、环境释放、宿主范围扩展或病害流行风险的系统评估。保持 draft 和待安全审核。',
       'https://www.ncbi.nlm.nih.gov/nuccore/MG969964',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'uropyxis-daleae-socoromensis'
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
    'A New Report of Uropyxis daleae in the Andes Range Mountains of Atacama Desert, Chile',
    'Germán Sepúlveda; Wilson Huanca-Mamani; Mabel Arismendi; Mauricio Salazar; Bernardo A. Latorre',
    'Advances in Microbiology',
    2021,
    '10.4236/aim.2021.116025',
    'https://www.scirp.org/journal/paperinformation?paperid=110196',
    '中文编辑摘要：研究在智利北部安第斯高地 Dalea pennellii var. chilensis 野生种群中记录到 Uropyxis daleae 锈病。作者结合夏孢子、冬孢子形态和 LSU rDNA 分析，提出新变种 Uropyxis daleae var. socoromensis。该锈菌在叶片和茎部形成深褐至黑色锈斑，序列登录号为 MG969964、MN337263 和 MN337264。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2021.116025')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Sepúlveda 等（2021）在智利北部安第斯山脉 Socoroma 高地的 Dalea pennellii var. chilensis 上记录到锈病，并依据宿主症状、夏孢子和冬孢子形态以及 LSU rDNA 序列提出 Uropyxis daleae var. socoromensis。样品采自约 3200 m 海拔处，标本存于 CONC-F 1894。三个感染植株样品的 LSU 片段长度为 1446、1456 和 1443 bp，登录号分别为 MG969964、MN337263 和 MN337264；与 U. daleae 参考序列 KY798364 的相似度为 91.20%。证据支持其作为宿主相关植物病原锈菌变种的分类和监测对象，不支持生防、人工培养或工业应用结论。',
       'high',
       86
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2021.116025')
WHERE s.slug = 'uropyxis-daleae-socoromensis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '植物病理与真菌分类研究',
       '安第斯高地 retamilla 锈病的宿主关联监测与形态—分子鉴定',
       '高海拔、分布狭窄的原生植物病害可能被低估，单靠叶片症状难以区分近缘锈菌和种下分类单元。',
       '采集 Dalea pennellii var. chilensis 的感染叶片和茎部，结合夏孢子/冬孢子形态、SEM、LSU rDNA 测序和系统发育分析，记录 Uropyxis daleae var. socoromensis 的宿主与地理分布。',
       '研究提出了与 Socoroma 和 retamilla 宿主相关的新锈菌变种，并获得 MG969964、MN337263、MN337264 三条 LSU 序列。该结果适合病害监测和分类研究，不代表已有病害防治方案。',
       'research',
       'Sepúlveda et al. 2021; DOI: 10.4236/aim.2021.116025'
FROM species s
WHERE s.slug = 'uropyxis-daleae-socoromensis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = '安第斯高地 retamilla 锈病的宿主关联监测与形态—分子鉴定'
  );

COMMIT;
