-- 从 Chu et al. (2014) 补充 Batrachochytrium dendrobatidis（蛙壶菌）的两栖动物病原和 PCR 检测证据。
-- 本轮只添加 B. dendrobatidis；论文中的两栖动物宿主和环境样本不作为真菌条目写入。
-- 结果来自新泽西郊区单点调查，不能外推为区域流行率或当前全球分布。
BEGIN;

INSERT INTO function_tags (name, code, description, sort_order)
VALUES (
    '动物病原',
    'animal-pathogen',
    '感染动物并可导致疾病或病原携带状态；具体宿主范围、致病力和风险必须落实到物种、菌株及实验条件。',
    27
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO taxonomies (
    kingdom, phylum, class_name, order_name, family, genus, species_epithet,
    full_path, source
)
SELECT
    'Fungi', 'Chytridiomycota', 'Chytridiomycetes', 'Rhizophydiales', NULL,
    'Batrachochytrium', 'dendrobatidis',
    'Fungi; Chytridiomycota; Chytridiomycetes; Rhizophydiales; Batrachochytrium; Batrachochytrium dendrobatidis',
    'Chu et al. 2014; DOI: 10.4236/aim.2014.416126; NCBI Taxonomy 109871'
WHERE NOT EXISTS (
    SELECT 1 FROM taxonomies
    WHERE full_path = 'Fungi; Chytridiomycota; Chytridiomycetes; Rhizophydiales; Batrachochytrium; Batrachochytrium dendrobatidis'
);

INSERT INTO species (
    slug, latin_name, chinese_name, taxonomy_id, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
SELECT
    'batrachochytrium-dendrobatidis',
    'Batrachochytrium dendrobatidis',
    '蛙壶菌',
    t.id,
    NULL,
    'fungi',
    '两栖动物皮肤角质组织及其相关湿地环境；本文调查地点为美国新泽西州 Bedminster River Road Park',
    'BSL-2（动物病原；需按现行要求核实）',
    FALSE,
    'Batrachochytrium dendrobatidis（Bd）是可感染两栖动物角质化皮肤组织的壶菌。在新泽西州 Bedminster 郊区调查中，53 份来自 4 种两栖动物的皮肤拭子中有 39 份 PCR 阳性，总阳性率为 73.6%；10 份土壤和 8 份水样均未检出 Bd。研究使用 Bd1aF/Bd2aR 靶向 ITS1/ITS2 片段，产物约 296–300 bp，并通过测序和 BLAST 验证。该条目记录动物病原和分子监测证据，不代表单点调查之外的流行率。',
    'draft',
    NULL
FROM taxonomies t
WHERE t.full_path = 'Fungi; Chytridiomycota; Chytridiomycetes; Rhizophydiales; Batrachochytrium; Batrachochytrium dendrobatidis'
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
SELECT s.id, v.alias_name, v.alias_type, 'Chu et al. 2014; DOI: 10.4236/aim.2014.416126'
FROM species s
CROSS JOIN (VALUES
    ('Bd', 'abbreviation'),
    ('amphibian chytrid fungus', 'common-name'),
    ('蛙壶菌', 'common-name')
) AS v(alias_name, alias_type)
WHERE s.slug = 'batrachochytrium-dendrobatidis'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND lower(a.alias_name) = lower(v.alias_name)
  );

INSERT INTO species_functions (
    species_id, function_tag_id, description, function_strength,
    verification_method, applicable_environment, confidence_score
)
SELECT s.id, ft.id,
       'Bd 可感染两栖动物皮肤角质组织并与壶菌病相关。本文在新泽西郊区对 4 种两栖动物皮肤拭子进行 PCR 检测，53 份样本中 39 份阳性，总阳性率 73.6%；阳性产物约 296–300 bp，测序后与已报道 Bd ITS1/ITS2 区域相似度为 97%–100%。',
       'high',
       'Bd1aF/Bd2aR 靶向 PCR、2% 琼脂糖凝胶电泳、PCR 产物测序和 NCBI BLAST 同源性验证',
       '两栖动物皮肤拭子病原监测和壶菌病生态调查',
       95
FROM species s
JOIN function_tags ft ON ft.code = 'animal-pathogen'
WHERE s.slug = 'batrachochytrium-dendrobatidis'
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
       '1% 胰蛋白胨培养基；Bd 阳性对照培养物',
       NULL, NULL,
       '论文未报告',
       '论文未报告培养周期；样本和 DNA 提取物按 −20℃保存、4℃处理',
       'Bd 培养物由美国缅因大学 Joyce Longcore 实验室提供，并用于阳性对照和 DNA 提取。论文未给出培养温度、摇速或培养周期，因此数据库不补写具体培养参数。'
FROM species s
WHERE s.slug = 'batrachochytrium-dendrobatidis'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = '1% 胰蛋白胨培养基；Bd 阳性对照培养物'
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, genome_url, curated_level
)
SELECT s.id,
       '真菌界、壶菌门、壶菌纲、Rhizophydiales、Batrachochytrium 属；当前分类资料中 Rhizophydiales 下的科级位置可记为未定。',
       '本文不以形态学为主要鉴定依据，未给出可用于本项目的游动孢子囊或孢子形态测量；主要使用皮肤拭子 PCR、测序和 BLAST 鉴定。',
       '壶菌型两栖动物病原；可感染两栖动物角质化皮肤组织。本文使用 1% 胰蛋白胨培养物作为阳性对照，未报告完整生长动力学。',
       '与两栖动物皮肤和湿地环境相关；本文调查点为新泽西州 Bedminster 的林地、草地、繁殖池塘和溪流周边。',
       '适用于两栖动物壶菌病监测、环境 DNA/皮肤拭子 PCR 方法验证、宿主阳性率调查和城市化栖息地风险研究。',
       '动物病原真菌，需按现行病原微生物管理和动物感染实验要求开展工作；本论文为野外检测研究，不构成培养、动物感染或防疫操作许可。数据库保留 BSL-2 风险提示并维持 draft 状态。',
       NULL,
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'batrachochytrium-dendrobatidis'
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
    'Molecular Identification of a Fungal Pathogen Batrachochytrium dendrobatidis and Its Impact on Urbanized New Jersey',
    'Tin-Chun Chu; Meiyin Wu; Lauren Pohren; Bobak Haghjoo; Christina Soman; Lee H. Lee',
    'Advances in Microbiology',
    2014,
    '10.4236/aim.2014.416126',
    'https://www.scirp.org/journal/paperinformation?paperid=52040',
    '中文编辑摘要：研究在美国新泽西州中部郊区调查两栖动物迁移、道路死亡风险和蛙壶菌（Bd）感染。73 d 内通过 24 个陷阱记录 687 个、隶属 7 个两栖动物物种的个体；其中 4 个物种的 53 份皮肤拭子用于 Bd PCR 检测，39 份阳性，总阳性率为 73.6%。10 份土壤和 8 份水样均未检出 Bd。研究使用 Bd1aF/Bd2aR 扩增 ITS 区域，产物经测序和 BLAST 验证。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l
    WHERE lower(l.doi) = lower('10.4236/aim.2014.416126')
);

INSERT INTO evidences (
    species_id, function_tag_id, literature_id, conclusion,
    evidence_level, evidence_score
)
SELECT s.id, ft.id, l.id,
       'Chu 等（2014）在新泽西州 Bedminster River Road Park 设置 24 个陷阱，73 d 内记录 687 个、隶属 7 个两栖动物物种的个体。对 American Toad、Spring Peeper、Green Frog 和 Northern Grey Tree Frog 的 53 份皮肤拭子进行 Bd1aF/Bd2aR PCR：American Toad 23/30（76.67%）、Spring Peeper 9/11（81.8%）、Green Frog 2/6（33.33%）、Northern Grey Tree Frog 5/6（83.3%）阳性，总计 39/53（73.6%）。PCR 产物约 296–300 bp，测序后与已报道 Bd ITS1/ITS2 区域相似度为 97%–100%。10 份土壤和 8 份水样均未检出 Bd。该证据支持特定调查点两栖动物皮肤拭子中的 Bd 分子检出和动物病原属性，不代表区域流行率。',
       'high',
       95
FROM species s
JOIN function_tags ft ON ft.code = 'animal-pathogen'
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2014.416126')
WHERE s.slug = 'batrachochytrium-dendrobatidis'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id AND e.function_tag_id = ft.id
  );

INSERT INTO application_cases (
    species_id, industry, scenario, problem, solution,
    result_summary, maturity_level, source
)
SELECT s.id,
       '动物健康与生态监测',
       'Batrachochytrium dendrobatidis 两栖动物皮肤拭子 PCR 监测',
       '城市化栖息地中的道路、湿地破碎化和病原传播可能共同影响两栖动物种群，需要区分宿主感染与环境样本检出。',
       '在春季迁移通道设置陷阱采样，对两栖动物腹部皮肤拭子进行 DNA 提取、Bd1aF/Bd2aR PCR、凝胶电泳、测序和 BLAST 验证，并同步检测土壤和水样。',
       '53 份两栖动物皮肤拭子中 39 份阳性（73.6%）；土壤 10 份、水样 8 份均未检出。该流程可作为受控监测研究参考，但需要 qPCR、重复地点和更大样本量才能估计感染强度与区域风险。',
       'research',
       'Chu et al. 2014; DOI: 10.4236/aim.2014.416126'
FROM species s
WHERE s.slug = 'batrachochytrium-dendrobatidis'
  AND NOT EXISTS (
      SELECT 1 FROM application_cases a
      WHERE a.species_id = s.id
        AND a.scenario = 'Batrachochytrium dendrobatidis 两栖动物皮肤拭子 PCR 监测'
  );

COMMIT;
