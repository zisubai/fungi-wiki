-- 从 Win & Ohga (2018) 补充 Agaricus blazei（姬松茸/巴西蘑菇）KUMB 1221 的培养基质、出菇和产量证据。
-- 本轮只添加 A. blazei；木屑、木片、玉米芯、马粪堆肥和覆土是培养材料，不作为真菌条目写入。
-- 结果来自单一菌株、小规模受控培养和第一潮产量比较，不能直接外推为商业化稳定产率。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '食用菌栽培',
    'edible-mushroom-cultivation',
    '用于食用或药食用大型真菌的菌种培养、基质配方、出菇管理和产量评价；具体安全性和商品化能力必须落实到菌株与工艺。',
    65
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae',
    'Agaricus', 'blazei',
    'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Agaricaceae; Agaricus; Agaricus blazei',
    'Win & Ohga 2018; Kerrigan 2005; DOI: 10.4236/aim.2018.810051; NCBI Taxonomy 79798'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Agaricaceae; Agaricus; Agaricus blazei'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'agaricus-blazei',
    'Agaricus blazei',
    '姬松茸',
    t.id,
    'KUMB 1221',
    'fungi',
    'Kyushu University Forest Production Control Laboratory；论文使用受控培养子实体',
    '待安全审核',
    FALSE,
    'Agaricus blazei（姬松茸，论文亦称 almond mushroom/Brazilian mushroom）是伞菌科食用大型真菌。Win 和 Ohga（2018）使用九州大学森林生产控制实验室的 KUMB 1221 菌株，比较马粪堆肥与硬木锯末、木片和玉米芯混合基质对菌丝生长、走菌、原基形成、子实体发育和第一潮产量的影响。100% 堆肥处理的总鲜重为 189.50 g、 biological efficiency（BE）为 62.15%、mushroom production（MP）为 27.07%；木片 25% 和玉米芯 25% 处理也表现较好。该研究适合记录食用菌栽培工艺起点，但产量来自单一菌株和小规模实验，论文也指出尚未达到经济商业化水平。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Basidiomycota; Agaricomycetes; Agaricales; Agaricaceae; Agaricus; Agaricus blazei'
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
SELECT s.id, v.alias_name, v.alias_type, 'Win & Ohga 2018; Kerrigan 2005; DOI: 10.4236/aim.2018.810051'
FROM species s
CROSS JOIN (VALUES
    ('Agaricus blazei Murrill', 'authority'),
    ('Agaricus subrufescens', 'taxonomic-correspondence'),
    ('almond mushroom', 'common-name'),
    ('Brazilian mushroom', 'common-name'),
    ('姬松茸', 'common-name'),
    ('KUMB 1221', 'strain')
) AS v(alias_name, alias_type)
WHERE s.slug = 'agaricus-blazei'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       '菌株 KUMB 1221 在马粪堆肥与农业副产物混合基质上完成走菌、原基形成和子实体生产。100% 堆肥处理第一潮总鲜重 189.50 g、BE 62.15%、MP 27.07%；木片 25% 和玉米芯 25% 处理分别达到 162.11 g/53.17%/23.16% 和 138.40 g/45.39%/19.77%。该结果是受控小规模培养证据，不代表所有菌株或生产设施的稳定产率。',
       'high',
       'PDA 菌种培养、复合基质配方、走菌/原基/出菇记录、第一潮鲜重和 BE/MP 计算；每处理 3 个重复，ANOVA + Tukey，p<0.05',
       '食用菌受控培养、农业副产物基质利用和出菇管理',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'edible-mushroom-cultivation'
WHERE s.slug = 'agaricus-blazei'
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
       'PDA 菌种培养；一年发酵马粪堆肥与硬木锯末/木片/玉米芯复合基质；米糠或麦麸补充；本地土覆土',
       18.5, 25.0,
       NULL, NULL,
       '良好通风；培养袋 CO2 约 1000 ppm并自动通气',
       'PDA 25±1℃暗培养；走菌 17–26 d；第一潮总周期 35–57 d（不同基质）；约 90% 产量在第一潮采收',
       'PDA 121℃灭菌 15 min，菌种每 3 个月继代。基质为一年发酵马粪垫料堆肥与硬木锯末、硬木木片或玉米芯按农业副产物 25%、50%、75% 或 100% 配比；米糠和麦麸通常补充 20%（w/w），100% 堆肥处理补充 50%。预试验将基质含水量调至 60%。湿基质 700 g 装入带透气孔聚丙烯袋，接种量 2%，121℃灭菌 1 h；走菌室 23℃、相对湿度 80%。完全走菌后用 3.5–4 cm 未经热处理或化学处理的本地土覆土，出菇环境 18.5–21.5℃、相对湿度 85%、良好通风。论文未报告完整 pH 数值。'
FROM species s
WHERE s.slug = 'agaricus-blazei'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'PDA 菌种培养；一年发酵马粪堆肥与硬木锯末/木片/玉米芯复合基质；米糠或麦麸补充；本地土覆土'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、担子菌门、Agaricomycetes、伞菌目（Agaricales）、伞菌科（Agaricaceae）、Agaricus 属。论文使用 A. blazei；该名称与 A. subrufescens 的对应关系在文献中存在命名和概念边界讨论，项目保留论文名并记录对应名。',
       '论文将菌丝密度分为 thin、somewhat thin、compact 和 somewhat compact；研究重点是菌丝扩展、白度、原基和子实体产量，未提供用于物种鉴定的完整宏观/微观形态描述。',
       'PDA 上 25±1℃暗培养；复合堆肥基质上 23℃、相对湿度 80%、CO2 约 1000 ppm 走菌；覆土后 18.5–21.5℃、相对湿度 85% 并保持通风出菇。含水量预试验以 60% 为较适条件。',
       '论文讨论其自然有机凋落物生态背景，但本研究材料为九州大学来源的受控培养菌株和子实体；农业副产物的粒径、含水量、通气和 C:N 等因素会影响结果。',
       '适用于食用菌基质筛选、农业副产物资源化、走菌和出菇参数比较，以及 BE/MP 等栽培指标的研究级基线建立。',
       '姬松茸的食用或药食用背景不能替代具体菌株、污染物、毒理和法规审核。本文只研究 KUMB 1221 的小规模培养，且作者指出产量仍不足以直接达到经济商业化；数据库条目保持 draft 和待安全审核。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'agaricus-blazei'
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
    'Study on the Cultivation of Agaricus blazei (Almond Mushroom) Grown on Compost Mixed with Selected Agro-Residues',
    'Tun Tun Win; Shoji Ohga',
    'Advances in Microbiology',
    2018,
    '10.4236/aim.2018.810051',
    'https://www.scirp.org/journal/paperinformation?paperid=87750',
    '中文编辑摘要：研究使用九州大学森林生产控制实验室的 Agaricus blazei KUMB 1221，比较一年发酵马粪堆肥与硬木锯末、木片和玉米芯按不同质量比例混合时的菌丝生长、走菌、原基形成、子实体发育和产量。木片 50% 处理走菌最快，为 17 d；玉米芯 75% 最慢，为 26 d。第一潮产量方面，100% 堆肥总鲜重 189.50 g、BE 62.15%、MP 27.07%，木片 25% 和玉米芯 25% 也表现较好。研究指出，虽然副产物混合基质可获得可接受产量，但本试验产量仍不足以直接达到经济商业化水平。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2018.810051')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Win 和 Ohga（2018）使用 A. blazei KUMB 1221 评价一年发酵马粪堆肥与硬木锯末、木片和玉米芯复合基质。基质副产物比例为 25%、50%、75% 或 100%，并补充米糠/麦麸；预试验将含水量调至 60%。菌袋走菌环境为 23℃、相对湿度 80%、CO2 约 1000 ppm；完全走菌后覆 3.5–4 cm 本地土，在 18.5–21.5℃、相对湿度 85% 和良好通风条件下出菇。木片 50% 走菌最快（17 d），玉米芯 75% 最慢（26 d）。第一潮产量最高的 100% 堆肥处理总鲜重为 189.50 ± 3.97 g、BE 62.15%、MP 27.07%、单菇规格 94.75 ± 1.98 g；木片 25% 为 162.11 ± 4.34 g、BE 53.17%、MP 23.16%；玉米芯 25% 为 138.40 ± 6.56 g、BE 45.39%、MP 19.77%。每处理 3 个重复，使用 ANOVA 和 Tukey 检验（p<0.05）；产量数据主要来自第一潮，不能直接视为商业化稳定产率。',
       'high',
       88
FROM species s
JOIN function_tags ft ON ft.code = 'edible-mushroom-cultivation'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2018.810051')
WHERE s.slug = 'agaricus-blazei'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '食用菌栽培与农业副产物资源化',
       'Agaricus blazei KUMB 1221 复合堆肥基质和出菇产量筛选',
       '姬松茸的走菌速度、原基形成、子实体大小和生物学效率受堆肥、农业副产物比例、含水量、通气和覆土条件共同影响，需要在菌株和小规模工艺层面比较。',
       '以一年发酵马粪垫料堆肥为基础，分别加入硬木锯末、硬木木片或玉米芯，配合米糠/麦麸补充、60% 含水量、23℃走菌、3.5–4 cm 覆土和 18.5–21.5℃出菇，比较走菌时间、原基、第一潮鲜重、BE 和 MP。',
       '100% 堆肥处理的第一潮鲜重、BE 和 MP 最高，分别为 189.50 g、62.15% 和 27.07%；木片 25% 和玉米芯 25% 也属于较优处理。该结果可作为后续多菌株、多批次和商业设施验证的起点，不能直接作为生产配方保证。',
       'research',
       'Win & Ohga 2018; DOI: 10.4236/aim.2018.810051'
FROM species s
WHERE s.slug = 'agaricus-blazei'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Agaricus blazei KUMB 1221 复合堆肥基质和出菇产量筛选'
  );

COMMIT;
