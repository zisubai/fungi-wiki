-- 从 Sare et al. (2025) 补充 Metarhizium pingshaense S10/S26 的本地培养基和蚊虫生防证据。
-- 论文研究两个菌株，因此记录保留 S10 / S26，并在别名中分别保存两个菌株编号。
-- 论文未给出正式生物安全等级；记录保持为 draft，并标记为待安全审核。
BEGIN;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Clavicipitaceae',
    'Metarhizium', 'pingshaense',
    'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Metarhizium; Metarhizium pingshaense',
    'NCBI Taxonomy 1278899; DOI: 10.4236/aim.2025.152010'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Metarhizium; Metarhizium pingshaense'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'metarhizium-pingshaense',
    'Metarhizium pingshaense',
    NULL,
    t.id,
    'S10 / S26',
    'fungi',
    '布基纳法索本地实验室保存菌株；本研究在 Bobo-Dioulasso 和 Bama 评价当地食物基质培养',
    '待安全审核',
    FALSE,
    'Metarhizium pingshaense S10 和 S26 是用于疟疾媒介生物防治研究的昆虫病原真菌菌株。论文比较了米、玉米糊（MFL）、豆类和 PDA 培养基，发现豆类和不含罗望子的 MFL 支持较好生长；豆类培养的 S26 与 PDA 培养的 S26 均在 10 d 内造成 60% 蚊虫死亡，S10 在豆类和 PDA 上分别造成 50% 和 62% 死亡。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Ascomycota; Sordariomycetes; Hypocreales; Clavicipitaceae; Metarhizium; Metarhizium pingshaense'
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = EXCLUDED.chinese_name,
    taxonomy_id = EXCLUDED.taxonomy_id,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, v.alias_name, 'strain', 'Sare et al. 2025; DOI: 10.4236/aim.2025.152010'
FROM species s
CROSS JOIN (VALUES ('S10'), ('S26')) AS v(alias_name)
WHERE s.slug = 'metarhizium-pingshaense'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 S10 和 S26 具有昆虫病原真菌生防潜力；豆类基质培养的 S26 在 10 d 内造成 60% 雌性 Anopheles coluzzii 死亡，S10 在豆类基质和 PDA 上分别造成 50% 和 62% 死亡。',
       'medium',
       '不同基质培养、蚊虫喷雾感染、14 d 死亡监测、死蚊表面消毒后菌丝再培养',
       '疟疾媒介蚊虫的受控生物防治研究环境',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
WHERE s.slug = 'metarhizium-pingshaense'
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
       '豆类、玉米糊（MFL，不含/含罗望子）、米；PDA 对照',
       27, 27,
       '未明确',
       '8 d',
       '米基质：100 g 米加 200 mL 水，小火煮至少 30 min；MFL：100 g 玉米粉用 150 mL 温水调匀后加入沸水，含或不含罗望子，煮 20 min；豆类：100 g 豆在 1 L 水中煮 2 h。实验室已有 S10 和 S26 PDA 培养物，孢子/菌体刮取后用 0.05% Tween 80 或蒸馏水制备悬液，论文报告最终浓度为 1 × 10^7（未注明单位），接种平皿后 27℃培养 8 d。'
FROM species s
WHERE s.slug = 'metarhizium-pingshaense'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '豆类、玉米糊（MFL，不含/含罗望子）、米；PDA 对照'
        AND c.temperature_min = 27
        AND c.temperature_max = 27
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、子囊菌门、Sordariomycetes、肉座菌目（Hypocreales）、麦角菌科（Clavicipitaceae）、Metarhizium 属。NCBI Taxonomy ID 1278899。',
       '本文通过 40×光学显微镜观察孢子形态以辅助分类，但未在本条目论文中提供完整形态学描述。',
       '昆虫病原真菌；S10 和 S26 可在 PDA、豆类、米和玉米糊等基质上培养，生长和蚊虫致死率受基质影响。',
       '论文将 S10 和 S26 作为布基纳法索本地菌株用于研究；本论文未报告两株的具体首次采集地点和宿主来源。',
       '适用于昆虫病原真菌培养基优化、疟疾媒介蚊虫生物防治和低成本本地化生产研究。',
       '论文未给出正式生物安全等级、非靶标生物完整风险或田间释放评估；该菌对蚊虫具有昆虫病原性，项目保持待安全审核，不将实验室死亡率直接外推为田间防治效果。',
       'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=1278899',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'metarhizium-pingshaense'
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
    'Assessment of Local Substrates from Burkina Faso for the Growth of Entomopathogenic Fungi Metarhizium pingshaense for Malaria Vector Control Perspectives',
    'Issiaka Sare; Carine Letitia Traore; Armel Judicael Lingani; Abdoulaye Diabate; Etienne Bilgo',
    'Advances in Microbiology',
    2025,
    '10.4236/aim.2025.152010',
    '中文编辑摘要：研究评价布基纳法索当地食物基质对昆虫病原真菌 Metarhizium pingshaense 生长和疟疾媒介防治潜力的影响。研究选择米、玉米糊（MFL）和豆类，并接种 S10 和 S26 两株菌。8 d 后，豆类和不含罗望子的 MFL 支持较好生长，生长直径分别达到 2.13 cm 和约 1.91 cm，PDA 对照为 1.83 cm。毒力试验中，豆类和 PDA 培养的 S26 均造成 60% 蚊虫死亡；S10 在豆类和 PDA 上分别造成 50% 和 62% 死亡。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2025.152010')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Sare 等（2025）比较了 Metarhizium pingshaense S10 和 S26 在米、玉米糊（MFL，不含或含罗望子）、豆类和 PDA 培养基上的生长。8 d 后，豆类基质的真菌覆盖直径为 2.13 cm，不含罗望子的 MFL 约为 1.90–1.91 cm，PDA 约为 1.83 cm；含罗望子的 MFL 未观察到真菌生长。豆类基质培养的 S26 与 PDA 培养的 S26 在感染雌性 Anopheles coluzzii 后 10 d 均造成 60% 死亡；S10 在豆类基质和 PDA 上分别造成 50% 和 62% 死亡。试验使用 150 只雌蚊，分为 6 组，每组 25 只，喷雾接种后监测 14 d。死亡蚊虫经表面消毒、冲洗并置于 1% 琼脂上培养，5 d 后出现菌丝作为真菌致死的辅助判据。该证据支持菌株级昆虫病原和生防记录，但不等同于田间防治、非靶标安全或公共卫生效果。',
       'medium',
       84
FROM species s
JOIN function_tags ft ON ft.code = 'biocontrol'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2025.152010')
WHERE s.slug = 'metarhizium-pingshaense'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '农业生物技术与媒介生物防治',
       'Metarhizium pingshaense S10/S26 本地低成本培养与疟疾媒介蚊虫防治',
       '布基纳法索本地昆虫病原真菌规模化生产不足，需要使用当地可获得的食物基质降低培养成本并保持蚊虫致死能力。',
       '基于当地饮食调查选择米、玉米糊和豆类，比较其对 S10/S26 生长的支持，并将豆类培养物与 PDA 培养物用于 Anopheles coluzzii 喷雾感染试验。',
       '豆类和不含罗望子的 MFL 支持较好生长；豆类培养的 S26 保持了与 PDA 相当的 60% 蚊虫死亡率。S10 在 PDA 上死亡率为 62%，豆类上为 50%，提示培养基对不同菌株的生防表现可能存在差异。',
       'research',
       'Sare et al. 2025; DOI: 10.4236/aim.2025.152010'
FROM species s
WHERE s.slug = 'metarhizium-pingshaense'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Metarhizium pingshaense S10/S26 本地低成本培养与疟疾媒介蚊虫防治'
  );

COMMIT;
