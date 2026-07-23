INSERT INTO species(slug,latin_name,chinese_name,strain_number,organism_type,source_environment,safety_level,is_model_organism,summary,status,published_at)
VALUES
('penicillium-rubens','Penicillium rubens','产黄青霉','Wisconsin 54-1255','fungi','室内环境、食品及腐败有机物','BSL-1',FALSE,'青霉素工业生产相关的重要丝状真菌，也用于次级代谢和真菌发育研究。','published',NOW()),
('neurospora-crassa','Neurospora crassa','粗糙脉孢菌','OR74A','fungi','火烧植被与植物材料','BSL-1',TRUE,'经典丝状真菌模式生物，广泛用于遗传学、昼夜节律和代谢调控研究。','published',NOW()),
('schizosaccharomyces-pombe','Schizosaccharomyces pombe','裂殖酵母','972 h-','fungi','发酵饮品及植物相关环境','BSL-1',TRUE,'重要单细胞真核模式生物，常用于细胞周期、染色体和信号转导研究。','published',NOW()),
('yarrowia-lipolytica','Yarrowia lipolytica','解脂耶氏酵母','W29','fungi','富含油脂的食品及环境','BSL-1',TRUE,'擅长利用疏水底物的非传统酵母，是油脂化学品、有机酸和重组蛋白生产底盘。','published',NOW()),
('trichoderma-reesei','Trichoderma reesei','里氏木霉','QM6a','fungi','腐朽植物材料','BSL-1',FALSE,'具有强纤维素酶分泌能力，是木质纤维素降解酶工业生产的重要菌种。','published',NOW()),
('beauveria-bassiana','Beauveria bassiana','球孢白僵菌','','fungi','土壤及昆虫宿主','BSL-1',FALSE,'广谱昆虫病原真菌，部分菌株用于农业害虫生物防治。','published',NOW()),
('metarhizium-anisopliae','Metarhizium anisopliae','绿僵菌','','fungi','土壤、植物根际及昆虫宿主','BSL-1',FALSE,'常见昆虫病原真菌，可用于害虫生物防治与根际互作研究。','published',NOW()),
('rhodotorula-toruloides','Rhodotorula toruloides','圆红冬孢酵母','NP11','fungi','植物表面、土壤和水体','BSL-1',TRUE,'能够积累微生物油脂和类胡萝卜素，是可持续油脂化学品研究底盘。','published',NOW()),
('fusarium-venenatum','Fusarium venenatum','镰刀菌 A3/5','A3/5','fungi','土壤','BSL-1',FALSE,'用于真菌蛋白生产的工业丝状真菌；生产应用必须采用经过安全评价的特定菌株。','published',NOW()),
('pleurotus-ostreatus','Pleurotus ostreatus','糙皮侧耳','','fungi','阔叶木及木质纤维素基质','BSL-1',FALSE,'食药用白腐真菌，具有木质素降解能力，可用于食用菌生产和生物转化研究。','published',NOW())
ON CONFLICT(slug) DO UPDATE SET latin_name=EXCLUDED.latin_name,chinese_name=EXCLUDED.chinese_name,strain_number=EXCLUDED.strain_number,organism_type='fungi',source_environment=EXCLUDED.source_environment,safety_level=EXCLUDED.safety_level,is_model_organism=EXCLUDED.is_model_organism,summary=EXCLUDED.summary,status='published',published_at=COALESCE(species.published_at,NOW());

INSERT INTO culture_conditions(species_id,medium_name,temperature_min,temperature_max,ph_min,ph_max,salinity_min,salinity_max,oxygen_requirement,culture_time,notes)
SELECT s.id,v.medium,v.tmin,v.tmax,v.pmin,v.pmax,v.smin,v.smax,v.oxygen,v.duration,v.notes
FROM (VALUES
('penicillium-rubens','PDA',24.0,27.0,5.0,7.0,0.0,10.0,'好氧','4–7 d','工业生产需使用专用发酵培养基'),
('neurospora-crassa','Vogel minimal medium',25.0,30.0,5.5,6.5,0.0,10.0,'好氧','2–4 d','光照条件会影响部分表型'),
('schizosaccharomyces-pombe','YES',28.0,32.0,5.0,6.5,0.0,10.0,'兼性厌氧','1–3 d','模式菌常规培养参考范围'),
('yarrowia-lipolytica','YPD',28.0,30.0,5.5,7.0,0.0,20.0,'好氧','1–3 d','产脂培养通常需要较高碳氮比'),
('trichoderma-reesei','Mandels medium',25.0,30.0,4.5,6.0,0.0,10.0,'好氧','3–7 d','纤维素底物可诱导纤维素酶表达'),
('beauveria-bassiana','SDAY',24.0,28.0,5.5,7.0,0.0,10.0,'好氧','5–10 d','孢子制备需控制湿度和通气'),
('metarhizium-anisopliae','PDA',25.0,28.0,5.5,7.0,0.0,10.0,'好氧','5–10 d','不同菌株的产孢能力差异明显'),
('rhodotorula-toruloides','YPD',28.0,30.0,5.0,6.5,0.0,30.0,'好氧','2–4 d','油脂积累阶段常采用氮限制'),
('fusarium-venenatum','葡萄糖矿物盐培养基',28.0,30.0,5.5,6.5,0.0,10.0,'好氧','1–3 d','食品生产仅限经安全评价的生产株与受控工艺'),
('pleurotus-ostreatus','PDA / 木屑基质',24.0,28.0,5.0,7.0,0.0,10.0,'好氧','7–21 d','菌丝培养与子实体形成条件不同')
) v(slug,medium,tmin,tmax,pmin,pmax,smin,smax,oxygen,duration,notes)
JOIN species s ON s.slug=v.slug WHERE NOT EXISTS(SELECT 1 FROM culture_conditions c WHERE c.species_id=s.id);

INSERT INTO species_functions(species_id,function_tag_id,description,function_strength,verification_method,applicable_environment,confidence_score)
SELECT s.id,ft.id,v.description,'high','公开数据库与应用资料','受控培养或目标应用体系',85
FROM (VALUES
('penicillium-rubens','fermentation','青霉素及次级代谢物发酵'),
('neurospora-crassa','enzyme-production','基础代谢与酶调控模式研究'),
('schizosaccharomyces-pombe','fermentation','酵母生理与真核细胞研究'),
('yarrowia-lipolytica','fermentation','油脂化学品和有机酸发酵'),
('yarrowia-lipolytica','enzyme-production','脂肪酶与重组蛋白表达'),
('trichoderma-reesei','enzyme-production','纤维素酶和半纤维素酶生产'),
('trichoderma-reesei','biodegradation','木质纤维素生物降解'),
('beauveria-bassiana','biocontrol','农业害虫真菌防治'),
('metarhizium-anisopliae','biocontrol','昆虫病原真菌生物防治'),
('rhodotorula-toruloides','fermentation','微生物油脂与类胡萝卜素发酵'),
('fusarium-venenatum','fermentation','真菌蛋白连续发酵生产'),
('pleurotus-ostreatus','biodegradation','木质素与木质纤维素降解'),
('pleurotus-ostreatus','enzyme-production','漆酶等木质素降解酶生产')
) v(slug,code,description) JOIN species s ON s.slug=v.slug JOIN function_tags ft ON ft.code=v.code
ON CONFLICT(species_id,function_tag_id) DO NOTHING;

INSERT INTO species_aliases(species_id,alias_name,alias_type,source)
SELECT s.id,v.alias_name,v.alias_type,'curated seed'
FROM (VALUES
('penicillium-rubens','Penicillium chrysogenum','historical'),
('schizosaccharomyces-pombe','fission yeast','common'),
('yarrowia-lipolytica','Candida lipolytica','historical'),
('trichoderma-reesei','Hypocrea jecorina','synonym'),
('beauveria-bassiana','白僵菌','common'),
('metarhizium-anisopliae','Metarhizium','common'),
('rhodotorula-toruloides','Rhodosporidium toruloides','historical'),
('fusarium-venenatum','Fusarium graminearum A3/5','historical'),
('pleurotus-ostreatus','oyster mushroom','common')
) v(slug,alias_name,alias_type) JOIN species s ON s.slug=v.slug
WHERE NOT EXISTS(SELECT 1 FROM species_aliases a WHERE a.species_id=s.id AND lower(a.alias_name)=lower(v.alias_name));

INSERT INTO literatures(title,journal,source_url,abstract,source_type)
SELECT v.title,'NCBI Taxonomy',v.url,v.abstract,'database' FROM (VALUES
('Penicillium rubens taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Penicillium+rubens','分类、命名与关联序列资源入口。'),
('Neurospora crassa taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Neurospora+crassa','分类、命名与关联序列资源入口。'),
('Schizosaccharomyces pombe taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Schizosaccharomyces+pombe','分类、命名与关联序列资源入口。'),
('Yarrowia lipolytica taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Yarrowia+lipolytica','分类、命名与关联序列资源入口。'),
('Trichoderma reesei taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Trichoderma+reesei','分类、命名与关联序列资源入口。'),
('Beauveria bassiana taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Beauveria+bassiana','分类、命名与关联序列资源入口。'),
('Metarhizium anisopliae taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Metarhizium+anisopliae','分类、命名与关联序列资源入口。'),
('Rhodotorula toruloides taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Rhodotorula+toruloides','分类、命名与关联序列资源入口。'),
('Fusarium venenatum taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Fusarium+venenatum','分类、命名与关联序列资源入口。'),
('Pleurotus ostreatus taxonomy record','https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name=Pleurotus+ostreatus','分类、命名与关联序列资源入口。')
) v(title,url,abstract) WHERE NOT EXISTS(SELECT 1 FROM literatures l WHERE l.title=v.title);

INSERT INTO evidences(species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT s.id,ft.id,l.id,v.conclusion,'medium',75 FROM (VALUES
('penicillium-rubens','fermentation','Penicillium rubens taxonomy record','该物种与工业青霉素生产菌株密切相关。'),
('neurospora-crassa','enzyme-production','Neurospora crassa taxonomy record','该物种是经典丝状真菌遗传学模式生物。'),
('schizosaccharomyces-pombe','fermentation','Schizosaccharomyces pombe taxonomy record','该物种是细胞周期研究的重要真核模式生物。'),
('yarrowia-lipolytica','fermentation','Yarrowia lipolytica taxonomy record','该物种可作为油脂化学品发酵底盘。'),
('trichoderma-reesei','enzyme-production','Trichoderma reesei taxonomy record','该物种具有较强的纤维素酶分泌能力。'),
('beauveria-bassiana','biocontrol','Beauveria bassiana taxonomy record','部分菌株可用于昆虫害虫生物防治。'),
('metarhizium-anisopliae','biocontrol','Metarhizium anisopliae taxonomy record','部分菌株具有昆虫病原和生物防治特性。'),
('rhodotorula-toruloides','fermentation','Rhodotorula toruloides taxonomy record','该酵母具有积累油脂和类胡萝卜素的潜力。'),
('fusarium-venenatum','fermentation','Fusarium venenatum taxonomy record','特定安全生产株可用于真菌蛋白发酵。'),
('pleurotus-ostreatus','biodegradation','Pleurotus ostreatus taxonomy record','该白腐真菌能够参与木质素降解。')
) v(slug,code,title,conclusion) JOIN species s ON s.slug=v.slug JOIN function_tags ft ON ft.code=v.code JOIN literatures l ON l.title=v.title
WHERE NOT EXISTS(SELECT 1 FROM evidences e WHERE e.species_id=s.id AND e.literature_id=l.id);

INSERT INTO application_cases(species_id,industry,scenario,problem,solution,result_summary,maturity_level,source)
SELECT s.id,v.industry,v.scenario,v.problem,v.solution,v.result_summary,v.maturity,'NCBI Taxonomy 与公开应用资料'
FROM (VALUES
('penicillium-rubens','生物制药','青霉素发酵','提高抗生素发酵产率和稳定性','采用工业生产株并优化补料与供氧','形成成熟的大规模发酵工艺','commercial'),
('neurospora-crassa','科研服务','真菌遗传与节律研究','需要可遗传操作的丝状真菌模型','使用标准模式株和定义培养基','形成成熟的基础研究体系','research'),
('schizosaccharomyces-pombe','科研服务','真核细胞周期研究','需要结构较简单的真核单细胞模型','使用裂殖酵母遗传工具研究细胞周期','形成成熟的模式生物研究体系','research'),
('yarrowia-lipolytica','工业生物技术','微生物油脂生产','可持续油脂原料不足','构建产脂底盘并实施高碳氮比发酵','可获得油脂及衍生化学品','pilot'),
('trichoderma-reesei','生物炼制','纤维素酶生产','木质纤维素糖化成本较高','诱导培养并优化酶系分泌','形成商业化纤维素酶生产路线','commercial'),
('beauveria-bassiana','农业生物技术','昆虫害虫防治','化学农药使用压力较大','选用有效菌株制备真菌孢子制剂','部分产品已用于农业害虫防治','commercial'),
('metarhizium-anisopliae','农业生物技术','地下害虫与刺吸害虫防治','害虫持续危害且抗药性增加','使用经验证绿僵菌株进行生物防治','已形成多类菌剂和田间应用方案','commercial'),
('rhodotorula-toruloides','工业生物技术','类胡萝卜素与油脂发酵','天然色素和可持续油脂供应有限','优化碳源利用与氮限制发酵','具备中试开发潜力','pilot'),
('fusarium-venenatum','食品生物技术','真菌蛋白生产','需要低土地占用的蛋白来源','采用获批生产株连续发酵并进行RNA降低处理','形成商业化真菌蛋白产品','commercial'),
('pleurotus-ostreatus','食用菌与环保','农业废弃物生物转化','秸秆和木屑利用率有限','利用白腐真菌降解并转化木质纤维素','可同时获得食用菌产品和基质减量','commercial')
) v(slug,industry,scenario,problem,solution,result_summary,maturity) JOIN species s ON s.slug=v.slug
WHERE NOT EXISTS(SELECT 1 FROM application_cases a WHERE a.species_id=s.id AND a.scenario=v.scenario);
