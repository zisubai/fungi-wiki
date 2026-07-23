CREATE TEMP TABLE seed_fungi_017(slug TEXT,latin_name TEXT,chinese_name TEXT,function_code TEXT,safety_level TEXT) ON COMMIT DROP;
INSERT INTO seed_fungi_017 VALUES
('candida-utilis','Candida utilis','产朊假丝酵母','fermentation','BSL-1'),
('kluyveromyces-lactis','Kluyveromyces lactis','乳酸克鲁维酵母','fermentation','BSL-1'),
('kluyveromyces-marxianus','Kluyveromyces marxianus','马克斯克鲁维酵母','fermentation','BSL-1'),
('debaryomyces-hansenii','Debaryomyces hansenii','汉逊德巴利酵母','fermentation','BSL-1'),
('hanseniaspora-uvarum','Hanseniaspora uvarum','葡萄汁有孢汉逊酵母','fermentation','BSL-1'),
('zygosaccharomyces-rouxii','Zygosaccharomyces rouxii','鲁氏接合酵母','fermentation','BSL-1'),
('torulaspora-delbrueckii','Torulaspora delbrueckii','德尔布有孢圆酵母','fermentation','BSL-1'),
('brettanomyces-bruxellensis','Brettanomyces bruxellensis','布鲁塞尔酒香酵母','fermentation','BSL-1'),
('ogataea-polymorpha','Ogataea polymorpha','多形小川酵母','enzyme-production','BSL-1'),
('cyberlindnera-jadinii','Cyberlindnera jadinii','杰丁毕赤酵母','fermentation','BSL-1'),
('aspergillus-oryzae','Aspergillus oryzae','米曲霉','fermentation','BSL-1'),
('aspergillus-flavus','Aspergillus flavus','黄曲霉','enzyme-production','BSL-2'),
('aspergillus-nidulans','Aspergillus nidulans','构巢曲霉','enzyme-production','BSL-1'),
('aspergillus-terreus','Aspergillus terreus','土曲霉','fermentation','BSL-2'),
('aspergillus-fumigatus','Aspergillus fumigatus','烟曲霉','enzyme-production','BSL-2'),
('penicillium-expansum','Penicillium expansum','扩展青霉','enzyme-production','BSL-1'),
('penicillium-camemberti','Penicillium camemberti','白地霉青霉','fermentation','BSL-1'),
('penicillium-roqueforti','Penicillium roqueforti','娄地青霉','fermentation','BSL-1'),
('talaromyces-marneffei','Talaromyces marneffei','马尔尼菲篮状菌','enzyme-production','BSL-2'),
('monascus-purpureus','Monascus purpureus','紫色红曲霉','fermentation','BSL-1'),
('mucor-circinelloides','Mucor circinelloides','卷枝毛霉','fermentation','BSL-2'),
('rhizopus-oligosporus','Rhizopus oligosporus','少孢根霉','fermentation','BSL-1'),
('rhizopus-oryzae','Rhizopus oryzae','米根霉','fermentation','BSL-2'),
('lichtheimia-corymbifera','Lichtheimia corymbifera','伞枝犁头霉','enzyme-production','BSL-2'),
('cunninghamella-elegans','Cunninghamella elegans','雅致小克银汉霉','biodegradation','BSL-1'),
('mortierella-alpina','Mortierella alpina','高山被孢霉','fermentation','BSL-1'),
('blakeslea-trispora','Blakeslea trispora','三孢布拉霉','fermentation','BSL-1'),
('phycomyces-blakesleeanus','Phycomyces blakesleeanus','布氏须霉','enzyme-production','BSL-1'),
('agaricus-bisporus','Agaricus bisporus','双孢蘑菇','biodegradation','BSL-1'),
('lentinula-edodes','Lentinula edodes','香菇','biodegradation','BSL-1'),
('ganoderma-lingzhi','Ganoderma lingzhi','灵芝','enzyme-production','BSL-1'),
('flammulina-filiformis','Flammulina filiformis','金针菇','biodegradation','BSL-1'),
('volvariella-volvacea','Volvariella volvacea','草菇','biodegradation','BSL-1'),
('auricularia-heimuer','Auricularia heimuer','黑木耳','biodegradation','BSL-1'),
('hericium-erinaceus','Hericium erinaceus','猴头菇','enzyme-production','BSL-1'),
('grifola-frondosa','Grifola frondosa','灰树花','enzyme-production','BSL-1'),
('trametes-versicolor','Trametes versicolor','云芝','biodegradation','BSL-1'),
('phanerochaete-chrysosporium','Phanerochaete chrysosporium','黄孢原毛平革菌','biodegradation','BSL-1'),
('cordyceps-militaris','Cordyceps militaris','蛹虫草','fermentation','BSL-1'),
('ophiocordyceps-sinensis','Ophiocordyceps sinensis','冬虫夏草菌','fermentation','BSL-1'),
('clonostachys-rosea','Clonostachys rosea','粉红粘帚霉','biocontrol','BSL-1'),
('purpureocillium-lilacinum','Purpureocillium lilacinum','淡紫紫孢菌','biocontrol','BSL-2'),
('lecanicillium-lecanii','Lecanicillium lecanii','蜡蚧轮枝菌','biocontrol','BSL-1'),
('isaria-fumosorosea','Isaria fumosorosea','玫烟色棒束孢','biocontrol','BSL-1'),
('botrytis-cinerea','Botrytis cinerea','灰葡萄孢','biodegradation','BSL-1'),
('magnaporthe-oryzae','Magnaporthe oryzae','稻瘟病菌','biodegradation','BSL-1'),
('ustilago-maydis','Ustilago maydis','玉米黑粉菌','fermentation','BSL-1'),
('zymoseptoria-tritici','Zymoseptoria tritici','小麦壳针孢','biodegradation','BSL-1'),
('puccinia-graminis','Puccinia graminis','禾柄锈菌','biodegradation','BSL-1'),
('blumeria-graminis','Blumeria graminis','禾本科布氏白粉菌','biodegradation','BSL-1'),
('alternaria-alternata','Alternaria alternata','链格孢','biodegradation','BSL-2'),
('colletotrichum-gloeosporioides','Colletotrichum gloeosporioides','胶孢炭疽菌','biodegradation','BSL-1'),
('sclerotinia-sclerotiorum','Sclerotinia sclerotiorum','核盘菌','biodegradation','BSL-1'),
('verticillium-dahliae','Verticillium dahliae','大丽轮枝菌','biodegradation','BSL-1'),
('fusarium-oxysporum','Fusarium oxysporum','尖孢镰刀菌','biodegradation','BSL-2'),
('fusarium-graminearum','Fusarium graminearum','禾谷镰刀菌','biodegradation','BSL-2'),
('fusarium-solani','Fusarium solani','腐皮镰刀菌','biodegradation','BSL-2'),
('claviceps-purpurea','Claviceps purpurea','麦角菌','fermentation','BSL-2'),
('cryptococcus-neoformans','Cryptococcus neoformans','新生隐球菌','enzyme-production','BSL-2'),
('candida-albicans','Candida albicans','白假丝酵母','fermentation','BSL-2'),
('candida-auris','Candida auris','耳念珠菌','fermentation','BSL-2'),
('nakaseomyces-glabratus','Nakaseomyces glabratus','光滑念珠菌','fermentation','BSL-2'),
('malassezia-furfur','Malassezia furfur','糠秕马拉色菌','enzyme-production','BSL-2'),
('histoplasma-capsulatum','Histoplasma capsulatum','荚膜组织胞浆菌','enzyme-production','BSL-3'),
('coccidioides-immitis','Coccidioides immitis','粗球孢子菌','enzyme-production','BSL-3'),
('blastomyces-dermatitidis','Blastomyces dermatitidis','皮炎芽生菌','enzyme-production','BSL-3'),
('microsporum-canis','Microsporum canis','犬小孢子菌','enzyme-production','BSL-2'),
('trichophyton-rubrum','Trichophyton rubrum','红色毛癣菌','enzyme-production','BSL-2'),
('epidermophyton-floccosum','Epidermophyton floccosum','絮状表皮癣菌','enzyme-production','BSL-2'),
('pichia-kudriavzevii','Pichia kudriavzevii','库德里阿兹威毕赤酵母','fermentation','BSL-2'),
('starmerella-bombicola','Starmerella bombicola','熊蜂斯塔莫酵母','fermentation','BSL-1'),
('metschnikowia-pulcherrima','Metschnikowia pulcherrima','美极梅奇酵母','biocontrol','BSL-1'),
('wickerhamomyces-anomalus','Wickerhamomyces anomalus','异常威克汉姆酵母','biocontrol','BSL-1'),
('lipomyces-starkeyi','Lipomyces starkeyi','斯达氏油脂酵母','fermentation','BSL-1'),
('cutaneotrichosporon-oleaginosum','Cutaneotrichosporon oleaginosum','产油皮肤丝孢酵母','fermentation','BSL-1'),
('ashbya-gossypii','Ashbya gossypii','棉阿舒囊霉','fermentation','BSL-1'),
('acremonium-chrysogenum','Acremonium chrysogenum','产黄头孢霉','fermentation','BSL-1'),
('myceliophthora-thermophila','Myceliophthora thermophila','嗜热毁丝霉','enzyme-production','BSL-1');

INSERT INTO species(slug,latin_name,chinese_name,organism_type,source_environment,safety_level,is_model_organism,summary,status,published_at)
SELECT slug,latin_name,chinese_name,'fungi',
CASE WHEN safety_level IN ('BSL-2','BSL-3') THEN '临床、宿主或环境分离来源' ELSE '土壤、植物、食品或发酵环境' END,
safety_level,FALSE,
chinese_name||'（'||latin_name||'）的菌种主数据。该记录用于分类检索、功能关联与培养资料维护；具体应用须进行菌株级验证和风险评估。',
'published',NOW() FROM seed_fungi_017
ON CONFLICT(slug) DO UPDATE SET latin_name=EXCLUDED.latin_name,chinese_name=EXCLUDED.chinese_name,organism_type='fungi',safety_level=EXCLUDED.safety_level,summary=EXCLUDED.summary,status='published',published_at=COALESCE(species.published_at,NOW());

INSERT INTO culture_conditions(species_id,medium_name,temperature_min,temperature_max,ph_min,ph_max,salinity_min,salinity_max,oxygen_requirement,culture_time,notes)
SELECT s.id,
CASE WHEN d.function_code='fermentation' THEN 'YPD / 适用发酵培养基' WHEN d.function_code='biocontrol' THEN 'PDA / SDAY' ELSE 'PDA / 定义培养基' END,
CASE WHEN d.slug='myceliophthora-thermophila' THEN 40 ELSE 24 END,
CASE WHEN d.slug='myceliophthora-thermophila' THEN 50 ELSE 30 END,
4.5,7.0,0,10,'好氧','2–10 d','物种级参考范围；实际条件应按菌株、培养目的和保藏机构说明优化。'
FROM seed_fungi_017 d JOIN species s ON s.slug=d.slug
WHERE NOT EXISTS(SELECT 1 FROM culture_conditions c WHERE c.species_id=s.id);

INSERT INTO species_functions(species_id,function_tag_id,description,function_strength,verification_method,applicable_environment,confidence_score)
SELECT s.id,ft.id,'用于'||ft.name||'相关研究与应用资料归档。','medium','公开分类数据库与应用资料','菌株级验证后确定',70
FROM seed_fungi_017 d JOIN species s ON s.slug=d.slug JOIN function_tags ft ON ft.code=d.function_code
ON CONFLICT(species_id,function_tag_id) DO NOTHING;

INSERT INTO species_aliases(species_id,alias_name,alias_type,source)
SELECT s.id,d.chinese_name,'common','curated catalog' FROM seed_fungi_017 d JOIN species s ON s.slug=d.slug
WHERE NOT EXISTS(SELECT 1 FROM species_aliases a WHERE a.species_id=s.id AND lower(a.alias_name)=lower(d.chinese_name));

INSERT INTO literatures(title,journal,source_url,abstract,source_type)
SELECT d.latin_name||' taxonomy record','NCBI Taxonomy',
'https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?name='||replace(d.latin_name,' ','+'),
d.latin_name||' 的分类、命名及关联序列资源入口。','database'
FROM seed_fungi_017 d WHERE NOT EXISTS(SELECT 1 FROM literatures l WHERE l.title=d.latin_name||' taxonomy record');

INSERT INTO evidences(species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT s.id,ft.id,l.id,d.latin_name||' 已纳入真菌分类目录，并关联至'||ft.name||'专题；功能和应用强度需结合具体菌株及实验结果复核。','medium',70
FROM seed_fungi_017 d JOIN species s ON s.slug=d.slug JOIN function_tags ft ON ft.code=d.function_code JOIN literatures l ON l.title=d.latin_name||' taxonomy record'
WHERE NOT EXISTS(SELECT 1 FROM evidences e WHERE e.species_id=s.id AND e.literature_id=l.id);

INSERT INTO application_cases(species_id,industry,scenario,problem,solution,result_summary,maturity_level,source)
SELECT s.id,
CASE WHEN d.safety_level IN ('BSL-2','BSL-3') THEN '医学与安全研究' WHEN d.function_code='biocontrol' THEN '农业生物技术' WHEN d.function_code='fermentation' THEN '工业发酵' ELSE '工业生物技术' END,
d.chinese_name||'功能评估',
'需要建立可检索、可追溯的候选菌资源。',
'基于分类记录、培养条件和功能标签开展菌株级实验验证。',
'已形成结构化候选记录；应用效果和安全性仍需按场景验证。',
CASE WHEN d.safety_level IN ('BSL-2','BSL-3') THEN 'research' ELSE 'laboratory' END,
'NCBI Taxonomy 与公开资料索引'
FROM seed_fungi_017 d JOIN species s ON s.slug=d.slug
WHERE NOT EXISTS(SELECT 1 FROM application_cases a WHERE a.species_id=s.id AND a.scenario=d.chinese_name||'功能评估');

