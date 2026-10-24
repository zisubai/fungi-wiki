-- 从 Kwon et al. (2026) 补充铜绿假单胞菌 PAO1 及临床分离株的培养条件和抗菌材料证据。
-- 该记录保持为 draft：论文未给出正式生物安全等级，且研究为体外实验。
BEGIN;

INSERT INTO species (
    slug, latin_name, chinese_name, strain_number, organism_type,
    source_environment, safety_level, is_model_organism, summary, status, published_at
)
VALUES (
    'pseudomonas-aeruginosa',
    'Pseudomonas aeruginosa',
    '铜绿假单胞菌',
    'PAO1',
    'bacteria',
    '人体、医疗器械表面、临床分离株',
    '待安全审核',
    FALSE,
    '革兰氏阴性机会致病菌，可引起肺部、血流和尿路感染，并可在留置医疗器械上形成生物被膜。本文以 PAO1 和 8 株多重耐药临床分离株评估 Ag/ZnO-HAp 纳米复合材料的体外杀菌作用。',
    'draft',
    NULL
)
ON CONFLICT (slug) DO UPDATE SET
    latin_name = EXCLUDED.latin_name,
    chinese_name = EXCLUDED.chinese_name,
    strain_number = EXCLUDED.strain_number,
    organism_type = EXCLUDED.organism_type,
    source_environment = EXCLUDED.source_environment,
    safety_level = EXCLUDED.safety_level,
    summary = EXCLUDED.summary,
    status = CASE WHEN species.status = 'published' THEN species.status ELSE 'draft' END,
    published_at = CASE WHEN species.status = 'published' THEN species.published_at ELSE NULL END;

INSERT INTO species_aliases (species_id, alias_name, alias_type, source)
SELECT s.id, 'PAO1', 'strain', 'Kwon et al. 2026; DOI: 10.4236/aim.2026.1610028'
FROM species s
WHERE s.slug = 'pseudomonas-aeruginosa'
  AND NOT EXISTS (
      SELECT 1 FROM species_aliases a
      WHERE a.species_id = s.id AND a.alias_name = 'PAO1'
  );

INSERT INTO culture_conditions (
    species_id, medium_name, temperature_min, temperature_max,
    oxygen_requirement, culture_time, notes
)
SELECT s.id, 'Luria-Bertani (LB) agar or broth', 37, 37, 'aerobic', '14–24 h',
       '琼脂扩散试验过夜培养 14–18 h；杀菌试验处理 18 h；MBC 测定处理 16–18 h 后在 LB 琼脂培养 24 h。论文来源：Kwon et al. 2026，DOI: 10.4236/aim.2026.1610028。'
FROM species s
WHERE s.slug = 'pseudomonas-aeruginosa'
  AND NOT EXISTS (
      SELECT 1 FROM culture_conditions c
      WHERE c.species_id = s.id
        AND c.medium_name = 'Luria-Bertani (LB) agar or broth'
        AND c.temperature_min = 37
        AND c.temperature_max = 37
  );

INSERT INTO species_profiles (
    species_id, taxonomy_summary, morphology, physiology, ecology,
    research_value, safety_notes, curated_level
)
SELECT s.id,
       '革兰氏阴性细菌；本文未提供完整分类路径。',
       '本文未报告形态学测定；研究对象为 P. aeruginosa PAO1 及临床分离株。',
       '具有较强代谢适应性；可形成生物被膜；本文在 LB 培养基、37℃、好氧条件下培养。',
       '可存在于人体、医疗器械表面等环境；本文使用临床分离株开展抗菌材料测试。',
       'PAO1 可用于抗菌材料体外评价；临床分离株显示出材料敏感性和 MBC 的菌株间差异。',
       '论文将其描述为机会致病菌和多重耐药临床病原体；正式生物安全等级需由项目专家按机构规范审核。',
       'paper-derived-draft'
FROM species s
WHERE s.slug = 'pseudomonas-aeruginosa'
  AND NOT EXISTS (SELECT 1 FROM species_profiles p WHERE p.species_id = s.id);

INSERT INTO literatures (
    title, authors, journal, publication_year, doi, source_url, abstract, source_type
)
SELECT
    'Differential Roles of Ag and ZnO in Bactericidal Activity of Ag/ZnO-Hydroxyapatite Nanocomposites against Multidrug-Resistant Clinical Isolates of Pseudomonas aeruginosa',
    'Dong H. Kwon; Azzedine Bensalem; Radika Talwar; Prachiben V. Patel; Oguz Kaan Kucukosman',
    'Advances in Microbiology',
    2026,
    '10.4236/aim.2026.1610028',
    'https://doi.org/10.4236/aim.2026.1610028',
    '中文编辑摘要：研究比较 4 种 Ag/ZnO-HAp 纳米复合材料对 P. aeruginosa PAO1 和 8 株多重耐药临床分离株的体外杀菌作用。材料 D 的总体杀菌效力最高，其次为 B、C、A；Ag 是主要贡献因素，ZnO 起次要作用，较高 ZnO 可能抑制 Ag 活性。临床分离株 MBC 为 <0.06 至 >4 mg/mL。该证据支持铜绿假单胞菌的抗菌材料体外评价，不等同于临床疗效或人体安全性。',
    'paper'
WHERE NOT EXISTS (
    SELECT 1 FROM literatures l WHERE lower(l.doi) = lower('10.4236/aim.2026.1610028')
);

INSERT INTO evidences (
    species_id, literature_id, conclusion, evidence_level, evidence_score
)
SELECT s.id, l.id,
       'Kwon 等（2026）在 PAO1 上报告：Ag/ZnO-HAp 纳米复合材料 A、B、C、D 的 Ag:ZnO 摩尔比分别为 0.005:0.005、0.01:0.005、0.005:0.01、0.01:0.01；0.1 mg 材料的抑菌圈分别为 8、11、11、12 mm；0.125 mg/mL、18 h 条件下的对数降低值分别为 1.34、5.07、1.67、5.69；0.5 mg/mL 时间杀灭试验的特异性死亡速率分别为 0.034、0.070、0.054、0.082 min⁻¹，D 的杀菌效力最高。8 株临床分离株的 MBC（mg/mL）如下：NY98 为 A 2、B <0.063、C 0.5、D <0.063；NY214 为 4、1、2、0.5；NY215 为 0.063、0.25、0.5、<0.063；NY219 为 4、1、1、0.5；NY220 为 2、0.125、2、0.063；NY268 为 >4、2、>4、0.25；NY269 为 >4、2、>4、1；原文编号为 NY273- 的分离株为 >4、2、>4、1。证据为体外实验，不能直接外推为临床疗效；原文未给出正式生物安全等级。',
       'medium',
       78
FROM species s
JOIN literatures l ON lower(l.doi) = lower('10.4236/aim.2026.1610028')
WHERE s.slug = 'pseudomonas-aeruginosa'
  AND NOT EXISTS (
      SELECT 1 FROM evidences e
      WHERE e.species_id = s.id AND e.literature_id = l.id
  );

COMMIT;
