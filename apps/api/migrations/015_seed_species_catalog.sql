INSERT INTO species(slug, latin_name, chinese_name, strain_number, organism_type, source_environment, safety_level, is_model_organism, summary, status, published_at)
VALUES
('escherichia-coli-k12','Escherichia coli K-12','大肠杆菌 K-12','K-12','bacteria','肠道分离株 / 实验室培养','BSL-1',TRUE,'经典模式细菌和分子生物学底盘，广泛用于重组蛋白表达、代谢工程与基础遗传研究。','published',NOW()),
('pseudomonas-fluorescens','Pseudomonas fluorescens','荧光假单胞菌','','bacteria','土壤与植物根际','BSL-1',FALSE,'常见根际细菌，部分菌株可产生抑菌代谢物，用于植物促生和生物防治研究。','published',NOW()),
('rhizobium-leguminosarum','Rhizobium leguminosarum','豆科根瘤菌','','bacteria','豆科植物根瘤与根际','BSL-1',FALSE,'能够与多种豆科植物形成共生根瘤并固定氮，是研究植物—微生物共生的重要材料。','published',NOW()),
('lactiplantibacillus-plantarum','Lactiplantibacillus plantarum','植物乳植杆菌','','bacteria','发酵食品与植物材料','BSL-1',FALSE,'耐受较宽的环境条件，可进行乳酸发酵，常用于食品发酵和微生态研究。','published',NOW()),
('aspergillus-niger','Aspergillus niger','黑曲霉','','fungi','土壤、腐败植物与食品环境','BSL-1',FALSE,'重要工业丝状真菌，可生产柠檬酸及多种水解酶；使用时需进行菌株级安全评估。','published',NOW()),
('trichoderma-harzianum','Trichoderma harzianum','哈茨木霉','','fungi','土壤与植物根际','BSL-1',FALSE,'具有菌寄生、竞争和诱导植物抗性等特征，是常见的生物防治研究对象。','published',NOW()),
('komagataella-phaffii','Komagataella phaffii','巴斯德毕赤酵母','','fungi','植物相关环境 / 实验室培养','BSL-1',TRUE,'常用真核蛋白表达底盘，适合高密度培养及分泌蛋白生产。','published',NOW()),
('methanocaldococcus-jannaschii','Methanocaldococcus jannaschii','詹氏甲烷球菌','DSM 2661','archaea','深海热液喷口','BSL-1',TRUE,'嗜热产甲烷古菌，是古菌基因组、极端环境适应与基础代谢研究的模式材料。','published',NOW()),
('haloferax-volcanii','Haloferax volcanii','火山盐盒菌','DS2','archaea','高盐湖泊与盐场','BSL-1',TRUE,'易于遗传操作的嗜盐古菌模式生物，用于研究古菌细胞生物学和高盐适应机制。','published',NOW()),
('enterobacteria-phage-t4','Escherichia virus T4','大肠杆菌噬菌体 T4','T4','virus','大肠杆菌相关水体与肠道环境','BSL-1',TRUE,'感染大肠杆菌的烈性噬菌体，是病毒装配、DNA复制和噬菌体生物学的经典模型。','published',NOW())
ON CONFLICT(slug) DO UPDATE SET
latin_name=EXCLUDED.latin_name, chinese_name=EXCLUDED.chinese_name, strain_number=EXCLUDED.strain_number,
organism_type=EXCLUDED.organism_type, source_environment=EXCLUDED.source_environment,
safety_level=EXCLUDED.safety_level, is_model_organism=EXCLUDED.is_model_organism,
summary=EXCLUDED.summary, status='published', published_at=COALESCE(species.published_at,NOW());

UPDATE species SET organism_type='fungi' WHERE slug='saccharomyces-cerevisiae';

INSERT INTO culture_conditions(species_id,medium_name,temperature_min,temperature_max,ph_min,ph_max,salinity_min,salinity_max,oxygen_requirement,culture_time,notes)
SELECT s.id,v.medium,v.tmin,v.tmax,v.pmin,v.pmax,v.smin,v.smax,v.oxygen,v.culture_time,v.notes
FROM (VALUES
('escherichia-coli-k12','LB',30.0,37.0,6.5,7.5,0.0,10.0,'兼性厌氧','12–24 h','常规实验室培养参考范围'),
('pseudomonas-fluorescens','King B',25.0,30.0,6.5,7.5,0.0,10.0,'好氧','24–48 h','菌株间培养需求可能不同'),
('rhizobium-leguminosarum','YEM',25.0,30.0,6.5,7.2,0.0,10.0,'好氧','2–4 d','共生表型需结合宿主植物验证'),
('lactiplantibacillus-plantarum','MRS',30.0,37.0,5.5,6.5,0.0,20.0,'兼性厌氧','24–48 h','乳酸菌常规富集培养条件'),
('aspergillus-niger','PDA',25.0,30.0,4.0,6.5,0.0,10.0,'好氧','3–7 d','注意孢子扩散与个体防护'),
('trichoderma-harzianum','PDA',25.0,30.0,5.0,7.0,0.0,10.0,'好氧','3–7 d','生防性状需进行菌株级验证'),
('komagataella-phaffii','YPD',28.0,30.0,5.0,6.5,0.0,10.0,'好氧','24–48 h','表达培养条件取决于载体和启动子'),
('methanocaldococcus-jannaschii','厌氧矿物盐培养基',80.0,88.0,5.5,7.0,20.0,35.0,'严格厌氧','2–5 d','需高温厌氧及甲烷生成培养设备'),
('haloferax-volcanii','Hv-YPC',42.0,45.0,6.8,7.5,150.0,250.0,'好氧','2–4 d','培养基需维持高盐浓度'),
('enterobacteria-phage-t4','E. coli 宿主培养体系',30.0,37.0,6.5,7.5,0.0,10.0,'依赖宿主','4–24 h','病毒不能使用无细胞培养基独立增殖')
) AS v(slug,medium,tmin,tmax,pmin,pmax,smin,smax,oxygen,culture_time,notes)
JOIN species s ON s.slug=v.slug
WHERE NOT EXISTS (SELECT 1 FROM culture_conditions c WHERE c.species_id=s.id);

INSERT INTO species_functions(species_id,function_tag_id,description,confidence_score)
SELECT s.id,ft.id,v.description,85
FROM (VALUES
('escherichia-coli-k12','enzyme-production','重组蛋白和酶表达底盘'),
('pseudomonas-fluorescens','biocontrol','根际竞争及抑菌代谢物研究'),
('pseudomonas-fluorescens','plant-growth-promotion','植物根际促生研究'),
('rhizobium-leguminosarum','nitrogen-fixation','豆科植物共生固氮'),
('lactiplantibacillus-plantarum','fermentation','乳酸发酵'),
('aspergillus-niger','enzyme-production','工业水解酶生产'),
('aspergillus-niger','fermentation','有机酸发酵'),
('trichoderma-harzianum','biocontrol','植物病原真菌生物防治'),
('komagataella-phaffii','enzyme-production','真核重组蛋白表达'),
('haloferax-volcanii','enzyme-production','嗜盐酶与古菌蛋白研究')
) AS v(slug,code,description)
JOIN species s ON s.slug=v.slug JOIN function_tags ft ON ft.code=v.code
ON CONFLICT(species_id,function_tag_id) DO NOTHING;

INSERT INTO species_aliases(species_id,alias_name,alias_type,source)
SELECT s.id,v.alias_name,'synonym','curated seed'
FROM (VALUES
('escherichia-coli-k12','E. coli K-12'),('lactiplantibacillus-plantarum','Lactobacillus plantarum'),
('komagataella-phaffii','Pichia pastoris'),('enterobacteria-phage-t4','T4 phage')
) AS v(slug,alias_name) JOIN species s ON s.slug=v.slug
WHERE NOT EXISTS (SELECT 1 FROM species_aliases a WHERE a.species_id=s.id AND lower(a.alias_name)=lower(v.alias_name));

INSERT INTO literatures(title,journal,source_url,abstract,source_type)
SELECT v.title,'NCBI Taxonomy',v.url,v.abstract,'database'
FROM (VALUES
('Aspergillus niger taxonomy and reference records','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=5061','黑曲霉分类与数据库参考记录。'),
('Trichoderma harzianum taxonomy and reference records','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=5544','哈茨木霉分类与数据库参考记录。'),
('Komagataella phaffii taxonomy and reference records','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=4922','巴斯德毕赤酵母分类与数据库参考记录。')
) AS v(title,url,abstract)
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE l.title=v.title);

INSERT INTO evidences(species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT s.id,ft.id,l.id,v.conclusion,'medium',80
FROM (VALUES
('aspergillus-niger','enzyme-production','Aspergillus niger taxonomy and reference records','该物种是工业酶与有机酸生产研究中常用的丝状真菌。'),
('trichoderma-harzianum','biocontrol','Trichoderma harzianum taxonomy and reference records','该物种的部分菌株用于植物病原真菌生物防治研究。'),
('komagataella-phaffii','enzyme-production','Komagataella phaffii taxonomy and reference records','该酵母是常用的真核重组蛋白表达底盘。')
) AS v(slug,code,title,conclusion)
JOIN species s ON s.slug=v.slug JOIN function_tags ft ON ft.code=v.code JOIN literatures l ON l.title=v.title
WHERE NOT EXISTS (SELECT 1 FROM evidences e WHERE e.species_id=s.id AND e.literature_id=l.id);

INSERT INTO application_cases(species_id,industry,scenario,problem,solution,result_summary,maturity_level,source)
SELECT s.id,v.industry,v.scenario,v.problem,v.solution,v.result_summary,v.maturity,v.source
FROM (VALUES
('aspergillus-niger','工业生物技术','有机酸与工业酶发酵','需要高效分泌有机酸或水解酶','筛选安全生产菌株并优化好氧发酵参数','形成可放大的发酵与下游纯化工艺','industrial','NCBI Taxonomy / 公开工业应用资料'),
('trichoderma-harzianum','农业生物技术','植物病害生物防治','土传病原真菌影响作物健康','使用经验证菌株进行拮抗、竞争及诱导抗性处理','部分菌株已形成商品化生防制剂','commercial','NCBI Taxonomy / 公开农业应用资料'),
('komagataella-phaffii','生物制药','重组蛋白表达','复杂蛋白在原核底盘中表达或折叠受限','构建酵母表达株并优化高密度发酵与分泌条件','广泛用于实验室和工业蛋白生产流程','industrial','NCBI Taxonomy / 公开表达系统资料')
) AS v(slug,industry,scenario,problem,solution,result_summary,maturity,source)
JOIN species s ON s.slug=v.slug
WHERE NOT EXISTS (SELECT 1 FROM application_cases a WHERE a.species_id=s.id AND a.scenario=v.scenario);
