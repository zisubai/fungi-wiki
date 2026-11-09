-- 从 Doolotkeldieva and Bobusheva (2017) 补充 Venturia inaequalis 的苹果黑星病和培养数据。
-- 论文同时测试了 Trichoderma viride 与 Streptomyces 拮抗菌；本轮只添加病原真菌 V. inaequalis，避免一次写入多株菌。
-- 论文未给出正式生物安全等级，条目保持 draft 并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Dothideomycetes', 'Venturiales', 'Venturiaceae',
    'Venturia', 'inaequalis',
    'Fungi; Ascomycota; Dothideomycetes; Venturiales; Venturiaceae; Venturia; Venturia inaequalis',
    'NCBI Taxonomy 5025; DOI: 10.4236/aim.2017.76035'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Dothideomycetes; Venturiales; Venturiaceae; Venturia; Venturia inaequalis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'venturia-inaequalis',
    'Venturia inaequalis',
    '苹果黑星病菌',
    t.id,
    NULL,
    'fungi',
    '吉尔吉斯斯坦楚河州和伊塞克湖州苹果园；来自病叶、芽、嫩梢和果实',
    '待安全审核',
    FALSE,
    'Venturia inaequalis 是苹果黑星病病原真菌。论文从吉尔吉斯斯坦多个苹果园病组织中分离自然菌株，比较马铃薯琼脂、苹果琼脂、Czapek 培养基和麦芽汁琼脂，并观察菌落、菌丝、分生孢子和分生孢子梗。苹果苗接种后，病原分生孢子悬液浓度为 1 × 10^5/mL；拮抗菌试验显示 Trichoderma viride 和部分 Streptomyces 菌株可降低叶片上的 V. inaequalis 分生孢子产生，其中 T. viride 两次处理后 25–35 d 的分生孢子量较对照降低约 90%–95%，田间病害发展在首次处理后 35–37 d 停止。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Dothideomycetes; Venturiales; Venturiaceae; Venturia; Venturia inaequalis'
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
SELECT s.id, v.alias_name, 'synonym', 'NCBI Taxonomy 5025; DOI: 10.4236/aim.2017.76035'
FROM species s
CROSS JOIN (VALUES ('Fusicladium pomi'), ('Spilocaea pomi')) AS v(alias_name)
WHERE s.slug = 'venturia-inaequalis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Venturia inaequalis 是苹果黑星病的病原真菌，可在苹果叶片、嫩梢、芽和果实上建立侵染，形成分生孢子并造成油状斑、坏死/褪绿病斑和黑褐色绒状孢子层。',
       'high',
       '病组织分离纯化、菌落和显微形态观察、苹果苗人工接种、病叶显微镜检查和分生孢子计数',
       '苹果病害诊断、抗病品种研究和受控植物病理环境',
       89
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
WHERE s.slug = 'venturia-inaequalis'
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
       '马铃薯琼脂、苹果琼脂、Czapek 培养基和麦芽汁琼脂',
       18, 28,
       6.2, 6.5,
       '未明确；常规平板培养',
       '苹果琼脂 24 h；Czapek 48–72 h；病原分离按菌落形态继续观察',
       '培养基配方：马铃薯 200 g、琼脂 15 g、水 1 L、pH 6.2；苹果琼脂为切碎苹果 200 g、琼脂 15 g、水 1 L、pH 6.5；Czapek pH 6.2；麦芽汁琼脂为麦芽汁 50 mL、琼脂 20 g、水 1 L、pH 6.5。研究在 18–28℃观察菌落和形态。'
FROM species s
WHERE s.slug = 'venturia-inaequalis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '马铃薯琼脂、苹果琼脂、Czapek 培养基和麦芽汁琼脂'
        AND c.temperature_min = 18
        AND c.temperature_max = 28
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Dothideomycetes、Venturiales、Venturiaceae、Venturia 属；NCBI Taxonomy ID 5025。',
       '苹果琼脂上菌落初期蓬松、浅棕色，成熟后变为乳棕色且质地更致密；显微镜下可见浅黄色有隔菌丝、透明至浅黄色椭圆/圆形分生孢子和簇状分生孢子梗。Czapek 培养基上菌落初期白色棉絮状，成熟后颜色变深；麦芽汁琼脂上生长较弱但持续。',
       '异宗配合真菌，具有有性和无性阶段；越冬于病叶，春季形成假囊壳并释放子囊孢子，随后通过分生孢子形成继发侵染。论文报道自然分离株可利用葡萄糖和纤维素。',
       '研究样品来自吉尔吉斯斯坦楚河州和伊塞克湖州苹果园的病叶、芽、嫩梢和果实。病原在苹果叶和果实组织上引起黑星病，并可在落叶中越冬。',
       '适用于苹果黑星病病原分离、培养基比较、分生孢子定量、拮抗菌筛选和果园综合病害管理研究。',
       '该菌是植物病原真菌。论文未给出人体生物安全等级、非靶标风险或正式农药注册信息；拮抗菌处理结果来自特定苹果品种和气候条件，不能直接外推为稳定田间效果。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=5025',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'venturia-inaequalis'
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
    'Scab Disease Caused by Venturia inaequalis on Apple Trees in Kyrgyzstan and Biological Agents to Control This Disease',
    'Tinatin Doolotkeldieva; Saykal Bobusheva',
    'Advances in Microbiology',
    2017,
    '10.4236/aim.2017.76035',
    'https://www.scirp.org/journal/paperinformation?paperid=76879',
    '中文编辑摘要：研究调查吉尔吉斯斯坦苹果树黑星病病原 Venturia inaequalis，并评价 Trichoderma viride 和 Streptomyces 菌株的拮抗作用。研究从病叶、芽、嫩梢和果实中分离自然菌株，在苹果琼脂、Czapek 培养基和麦芽汁琼脂上观察其培养和形态特征。苹果苗以 1 × 10^5/mL 的 V. inaequalis 分生孢子悬液接种，再喷施 1 × 10^6/mL 的拮抗菌悬液。T. viride 处理后，病原分生孢子产生量在 5 d 和 10 d 分别最多下降约 30% 和 80%，第二次处理后 25 d 和 35 d 分别最多下降约 90% 和 95%；两次处理在 35 d 内停止了苗期叶片病害进展。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2017.76035')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Doolotkeldieva 和 Bobusheva（2017）从吉尔吉斯斯坦楚河州和伊塞克湖州苹果园的病叶、芽、嫩梢和果实中分离 Venturia inaequalis。病原在苹果琼脂、Czapek 培养基和麦芽汁琼脂上表现出不同生长和形态；苹果琼脂上 24 h 可见快速生长，Czapek 培养基上 48–72 h 可观察到菌落和分生孢子形态。苹果苗以 1 × 10^5/mL 分生孢子悬液人工接种，5 d 后出现油状病斑，7 d 后出现坏死或褪绿病斑。研究在体外和苹果苗条件下比较拮抗微生物；Trichoderma viride 处理使病原分生孢子产生量在 5 d 后最多下降约 30%，10 d 后最多下降约 80%，第二次处理后 25 d 和 35 d 分别最多下降约 90% 和 95%。两次 T. viride 处理在 35 d 内停止苗期叶片病害进展，40 d 后观察到新叶和恢复。该证据支持 V. inaequalis 的植物病原记录及特定条件下的拮抗菌筛选，不等同于所有果园环境中的稳定防效。',
       'high',
       89
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2017.76035')
WHERE s.slug = 'venturia-inaequalis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '果树植物保护与生物防治筛选',
       'Venturia inaequalis 苹果黑星病病原分离与拮抗菌初筛',
       '苹果黑星病造成叶片和果实病斑，传统果园每季可能需要多次化学杀菌剂处理，需要筛选可用于综合管理的拮抗微生物。',
       '从吉尔吉斯斯坦苹果园病组织中分离 V. inaequalis，在多种培养基上确认形态，并在苹果苗和果园条件下使用 Trichoderma viride、Streptomyces 菌株进行拮抗试验。',
       'T. viride 两次处理后降低叶片病原分生孢子产生，并在苗期和试验果园中抑制病害进一步发展；Streptomyces C1-4 也能降低分生孢子量，但效果弱于 T. viride。',
       'research',
       'Doolotkeldieva and Bobusheva 2017; DOI: 10.4236/aim.2017.76035'
FROM species s
WHERE s.slug = 'venturia-inaequalis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Venturia inaequalis 苹果黑星病病原分离与拮抗菌初筛'
  );

COMMIT;
