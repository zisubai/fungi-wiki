-- 从 Degani and Cernica (2014) 补充 Harpophora maydis 的玉米晚枯病、分子诊断和药剂敏感性证据。
-- 论文使用 Harpophora maydis；NCBI 当前分类记录使用 Magnaporthiopsis maydis，二者作为论文名/当前名保留。
-- 该菌是植物病原真菌，论文未提供人体生物安全等级；条目保持 draft 并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Magnaporthales', 'Magnaporthaceae',
    'Magnaporthiopsis', 'maydis',
    'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Magnaporthaceae; Magnaporthiopsis; Magnaporthiopsis maydis',
    'NCBI Taxonomy 80373; DOI: 10.4236/aim.2014.42014'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Magnaporthaceae; Magnaporthiopsis; Magnaporthiopsis maydis'
);

INSERT INTO function_tags (name, code, description, sort_order)
VALUES ('植物病原', 'plant-pathogen', '导致植物病害并可用于植物病原诊断、抗性筛选和病害控制研究。', 25)
ON CONFLICT (code) DO NOTHING;

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'harpophora-maydis',
    'Harpophora maydis',
    NULL,
    t.id,
    'Hm-1 / Hm-2 / Hm-3 / Hm-4; CBS 133164 / CBS 133165 / CBS 133166',
    'fungi',
    '土壤传播和种子传播的玉米维管束病原；本文菌株来自以色列上加利利 Hula Valley Sde Nehemia 玉米田的萎蔫植株',
    '待安全审核',
    FALSE,
    'Harpophora maydis（NCBI 当前分类名 Magnaporthiopsis maydis）是玉米晚枯病的土壤传播和种子传播病原真菌。论文研究 Hm-1 至 Hm-4 四株以色列分离株，使用菌落/显微形态、Koch 法则和物种特异性 PCR 进行确认。在 PDA 上 28℃暗培养；PDB 液体培养 28℃、150 rpm、6 d。10 mg/L 活性成分条件下，四种杀菌剂显著抑制菌丝生长；幼苗试验中可在 Jubilee 和 Royalty 玉米组织中检出病原 DNA，Flutriafol 可将 Jubilee 幼苗组织中的病原 DNA 降至检测阈值以下。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Magnaporthales; Magnaporthaceae; Magnaporthiopsis; Magnaporthiopsis maydis'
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
SELECT s.id, v.alias_name, v.alias_type, 'Degani and Cernica 2014; NCBI Taxonomy 80373; DOI: 10.4236/aim.2014.42014'
FROM species s
CROSS JOIN (VALUES
    ('Magnaporthiopsis maydis', 'current-name'),
    ('Cephalosporium maydis', 'synonym'),
    ('Acremonium maydis', 'synonym'),
    ('Hm-1', 'strain'),
    ('Hm-2', 'strain'),
    ('Hm-3', 'strain'),
    ('Hm-4', 'strain'),
    ('CBS 133164', 'culture-collection'),
    ('CBS 133165', 'culture-collection'),
    ('CBS 133166', 'culture-collection')
) AS v(alias_name, alias_type)
WHERE s.slug = 'harpophora-maydis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Harpophora maydis 是玉米晚枯病病原真菌，可通过根部侵染进入玉米幼苗并在根、茎和叶组织中扩展。论文使用病原特异性 PCR、菌落/显微形态和幼苗、离体根致病性试验确认病原作用。',
       'high',
       'Koch 法则、菌落与显微形态、H. maydis 特异性 PCR、离体根感染丝观察和玉米幼苗致病性试验',
       '玉米病害诊断、抗病品种筛选和受控植物病理研究环境',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
WHERE s.slug = 'harpophora-maydis'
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
       '论文评价了 8 种商品化杀菌剂中的 4 种有效候选：Azoxystrobin、Flutriafol、26.7% Boscalid + 6.7% Pyraclostrobin 混剂和 Prochloraz；Flutriafol 还在幼苗试验中降低了宿主组织内的病原 DNA。',
       'medium',
       'PDA 平板菌丝径向生长抑制、离体根感染丝长度和幼苗病原 DNA PCR 检测',
       '受控玉米病害防治和杀菌剂筛选研究环境',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
WHERE s.slug = 'harpophora-maydis'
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
       'PDA 复苏/菌落培养；PDB 液体培养',
       28, 28,
       '摇床有氧；暗培养',
       'PDA 5 d；PDB 6 d',
       '四株 H. maydis 分离株在 PDA 上 28℃完全黑暗培养。制备接种物时，将 10 个直径 6 mm、来自 5 d 菌落边缘的琼脂块接入含 150 mL 无菌 PDB 的 200 mL 三角瓶，28℃、150 rpm 暗培养 6 d；过滤收集菌丝，匀浆后以无菌双蒸水重悬。玉米致病性试验在 30 ± 2℃、12 h 光/12 h 暗条件下进行。'
FROM species s
WHERE s.slug = 'harpophora-maydis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'PDA 复苏/菌落培养；PDB 液体培养'
        AND c.temperature_min = 28
        AND c.temperature_max = 28
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '论文名称为 Harpophora maydis；NCBI Taxonomy 80373 当前名称为 Magnaporthiopsis maydis，归入真菌界、子囊菌门、Sordariomycetes、Magnaporthales、Magnaporthaceae。',
       '以色列分离株通过菌落形态、显微特征、Koch 法则和 H. maydis 特异性 PCR 确认；论文同时列出 Cephalosporium maydis 和 Acremonium maydis 作为历史异名。',
       '土壤和种子传播的维管束病原，可形成菌核并通过根或中胚轴侵入幼苗。病害在 20–32℃发展较快，最佳病害发展温度约 21–27℃；土壤生长 pH 范围可为 4.5–10，最适约 pH 6.5。',
       '已知主要宿主为玉米和羽扇豆；论文研究的 Hm-1 至 Hm-4 来自以色列 Hula Valley 的萎蔫玉米植株。病原可在玉米残体上持续 12–15 个月，低湿条件下形成菌核以延长存活。',
       '适用于玉米晚枯病的早期分子诊断、玉米抗病品种筛选、杀菌剂初筛和离体根/幼苗致病性模型建立。',
       '这是植物病原真菌。论文没有给出人体生物安全等级、非靶标风险或田间药剂推荐；体外平板抑制、离体根感染和温室幼苗 PCR 结果不能直接外推为田间防治效果。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=80373',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'harpophora-maydis'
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
    'Diagnosis and Control of Harpophora maydis, the Cause of Late Wilt in Maize',
    'Ofir Degani; Gilad Cernica',
    'Advances in Microbiology',
    2014,
    '10.4236/aim.2014.42014',
    'https://www.scirp.org/journal/paperinformation?paperid=42212',
    '中文编辑摘要：研究评价以色列玉米晚枯病病原 Harpophora maydis 的致病性、分子诊断和杀菌剂抑制效果。研究使用 Hm-1 至 Hm-4 四株来自萎蔫玉米的分离株，通过菌落/显微形态、Koch 法则和 H. maydis 特异性 PCR 进行确认。四种杀菌剂在体外平板和离体根试验中抑制病原；在玉米幼苗中，病原 DNA 可在易感 Jubilee 和相对耐病 Royalty 品种组织内检出，感染后 Jubilee 根长下降。Flutriafol 处理可使 Jubilee 幼苗组织中的病原 DNA 降至检测阈值以下。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2014.42014')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Degani 和 Cernica（2014）研究 Hm-1、Hm-2、Hm-3 和 Hm-4 四株以色列 Harpophora maydis 分离株，其中 3 株已存入 CBS-KNAW，编号为 CBS 133164、CBS 133165 和 CBS 133166。菌株来自以色列上加利利 Hula Valley Sde Nehemia 的萎蔫玉米植株；研究通过 Koch 法则、菌落/显微特征和物种特异性 PCR 确认。菌株在 PDA 上 28℃暗培养，PDB 液体培养为 28℃、150 rpm、6 d。10 mg/L 活性成分、培养 5 d 的平板试验显示，Azoxystrobin、Flutriafol、26.7% Boscalid + 6.7% Pyraclostrobin 混剂和 Prochloraz 均显著抑制菌丝径向生长（P < 1 × 10^-5）；Prochloraz 与 Boscalid/Pyraclostrobin 混剂在该浓度下抑制更强，而在 1 mg/L 时 Flutriafol 相对更有效。离体根试验中，接种根均形成深褐色感染丝；无杀菌剂对照的感染丝长度超过处理组两倍。幼苗试验在 Jubilee 和 Royalty 玉米中检出病原 DNA，Jubilee 接种后根长下降；Flutriafol 处理可使 Jubilee 组织中的病原 DNA 降至检测阈值以下。该证据支持植物病原和受控药剂筛选记录，不等同于田间防治推荐。',
       'high',
       90
FROM species s
JOIN function_tags ft ON ft.code = 'plant-pathogen'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2014.42014')
WHERE s.slug = 'harpophora-maydis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       '论文建立了从 PDA 平板菌丝生长、离体根感染到玉米幼苗 PCR 检测的连续评价流程。四种杀菌剂均在研究所用条件下表现出抑制作用；Flutriafol 在 10 mg/L 活性成分下加入灌溉水并用于接种琼脂块的 Jubilee 幼苗，可使宿主组织内 H. maydis 特异性 DNA 降至检测阈值以下。研究同时提示体外、盆栽和田间结果可能不一致，因此该数据仅作为受控条件下的初筛证据。',
       'medium',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2014.42014')
WHERE s.slug = 'harpophora-maydis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '农业植物保护与植物病理诊断',
       'Harpophora maydis 玉米晚枯病的分子诊断与杀菌剂初筛',
       '玉米晚枯病可造成维管束萎蔫、根系受损和穗部发育不良，需要在田间试验前快速确认病原并筛除无效药剂。',
       '以物种特异性 PCR 结合菌落/显微特征确认病原，再依次开展 PDA 平板抑制、离体根感染和玉米幼苗病原 DNA 检测；用 Flutriafol 等候选药剂进行受控条件验证。',
       '四种杀菌剂在平板和离体根体系中表现出抑制作用；幼苗组织可检出 H. maydis DNA，Flutriafol 处理使 Jubilee 幼苗组织中的病原 DNA 低于检测阈值。研究明确指出这些结果仍需与田间效果区分。',
       'research',
       'Degani and Cernica 2014; DOI: 10.4236/aim.2014.42014'
FROM species s
WHERE s.slug = 'harpophora-maydis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Harpophora maydis 玉米晚枯病的分子诊断与杀菌剂初筛'
  );

COMMIT;
