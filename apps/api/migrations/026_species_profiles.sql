CREATE TABLE species_profiles (
    species_id UUID PRIMARY KEY REFERENCES species(id) ON DELETE CASCADE,
    taxonomy_summary TEXT NOT NULL DEFAULT '',
    morphology TEXT NOT NULL DEFAULT '',
    physiology TEXT NOT NULL DEFAULT '',
    ecology TEXT NOT NULL DEFAULT '',
    research_value TEXT NOT NULL DEFAULT '',
    safety_notes TEXT NOT NULL DEFAULT '',
    genome_url TEXT,
    curated_level VARCHAR(40) NOT NULL DEFAULT 'standard',
    reviewed_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT species_profiles_level_check CHECK (curated_level IN ('standard','featured','expert_reviewed'))
);

INSERT INTO species_profiles(species_id,taxonomy_summary,morphology,physiology,ecology,research_value,safety_notes,genome_url,curated_level,reviewed_at)
SELECT s.id,v.taxonomy,v.morphology,v.physiology,v.ecology,v.research,v.safety,v.genome_url,'featured',NOW()
FROM (VALUES
('saccharomyces-cerevisiae','子囊菌门酵母纲的出芽酵母，中文常称酿酒酵母。物种内不同工业株和实验室株的表型差异显著。','通常为卵圆形单细胞，以出芽方式繁殖；营养受限时部分菌株可形成子囊孢子。','兼性厌氧，可利用多种糖进行呼吸或乙醇发酵；温度、糖浓度和氧供会明显影响代谢分配。','广泛存在于果实、植物表面及发酵环境，也长期被人类用于食品和饮料生产。','真核遗传学和细胞生物学核心模式生物，也是乙醇、食品、酶和合成生物制造的重要底盘。','常用实验室和食品生产株通常按低风险管理，但结论不能直接外推到所有分离株。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/4932/'),
('escherichia-coli-k12','变形菌门肠杆菌目模式细菌 K-12 系谱；应与致病性大肠杆菌血清型明确区分。','革兰阴性短杆菌，无芽孢；不同衍生株的运动性和表面结构可能不同。','兼性厌氧、生长快，能利用多种碳源；丰富遗传工具支持精确的基因和代谢改造。','K-12 为长期实验室驯化系，与自然肠道和环境分离株的生态能力不同。','原核分子生物学、重组蛋白表达和代谢工程使用最广泛的底盘之一。','K-12 衍生株通常属于低风险实验材料，但宿主株、载体、插入片段和抗性标记仍需单独评估。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/83333/'),
('rhizobium-leguminosarum','变形菌门根瘤菌目成员，包含具有不同宿主范围的共生型。','革兰阴性杆菌，可在适宜宿主根部诱导形成根瘤；共生结构不能仅凭物种名称推断。','好氧异养，在根瘤低氧环境中通过共生固氮系统还原氮气。','主要分布于土壤、根际和豆科植物根瘤，宿主兼容性受共生质粒和植物基因型影响。','用于研究植物—微生物互作、共生固氮以及微生物肥料候选菌筛选。','通常按低风险环境菌管理；田间应用必须验证菌株身份、宿主范围、环境持留和当地法规。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/384/'),
('lactiplantibacillus-plantarum','厚壁菌门乳杆菌目成员，历史名称 Lactobacillus plantarum 仍常见于文献和产品资料。','革兰阳性、无芽孢杆菌，常呈短链；菌落和细胞形态会随培养条件变化。','以乳酸发酵为主，部分菌株耐酸、耐盐并具有较宽底物谱。','常见于植物材料、发酵食品以及动物相关微生境。','用于食品发酵、风味调控、保存技术和微生态研究，但功能高度依赖具体菌株。','不能仅凭物种名称宣称益生功效；食品或人体应用需要菌株级安全性和功效证据。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/1590/'),
('aspergillus-niger','子囊菌门曲霉属黑色曲霉类群成员，近缘种鉴定需要分子标记或基因组信息。','形成有隔菌丝和黑色分生孢子头，孢子易随空气传播。','好氧，分泌多类有机酸和水解酶；产量及代谢物谱受菌株和培养条件影响。','广泛存在于土壤、植物材料、食品和室内环境。','是柠檬酸及多种工业酶的重要生产菌，也是丝状真菌分泌研究平台。','部分菌株可能产生不期望代谢物或引起机会性感染；工业应用必须使用经鉴定和安全评价的生产株。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5061/'),
('trichoderma-harzianum','子囊菌门木霉属复合群成员，传统形态鉴定容易混淆近缘种。','生长较快，菌落常由白色转为绿色并产生大量分生孢子。','好氧，可分泌细胞壁降解酶和多种次级代谢物；拮抗能力具有菌株差异。','常见于土壤、根际和腐殖质丰富的植物材料。','用于菌寄生、根际定殖、植物抗性诱导和生物防治研究。','应用效果不能由物种名直接保证；应评估菌株身份、非靶标影响、制剂稳定性和作物适配性。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5544/'),
('komagataella-phaffii','子囊菌门甲醇营养型酵母，旧称 Pichia pastoris，在表达系统资料中仍广泛使用。','单细胞出芽酵母，在特定条件下可出现假菌丝样生长。','严格依赖氧供实现高密度生长，可利用甲醇的菌株适合醇氧化酶启动子表达系统。','天然分离记录多与植物和昆虫相关环境有关，工业中主要作为驯化表达底盘。','适于真核重组蛋白表达、分泌和高密度发酵，也用于代谢工程。','甲醇诱导涉及易燃和毒性风险；实际安全边界取决于宿主株、表达产物及生产工艺。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/4922/'),
('methanocaldococcus-jannaschii','广古菌门甲烷球菌类嗜热古菌，模式株 DSM 2661 来源于深海热液环境。','不形成细菌型细胞壁，细胞常呈球形并具有古菌膜脂结构。','严格厌氧、嗜热，以氢和二氧化碳等底物进行产甲烷代谢。','适应高温、还原性的海底热液生态位。','首批完成全基因组测序的古菌之一，是研究古菌基因组、翻译系统和极端适应的重要模型。','培养涉及高温、严格厌氧和可燃气体，应由具备相应设施与风险控制的实验室开展。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/2190/'),
('haloferax-volcanii','广古菌门盐盒菌科模式古菌，常用实验株源自 DS2。','细胞形态可随盐浓度变化，缺乏细菌型肽聚糖细胞壁。','极端嗜盐且好氧，细胞结构和蛋白稳定性依赖较高盐浓度。','典型来源为盐湖、盐场等高盐环境。','遗传工具成熟，用于研究古菌细胞生物学、DNA 修复、糖基化和高盐适应。','通常不按人类病原体管理，但高盐培养液、遗传修饰和环境释放仍需按实验规范控制。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/2246/'),
('enterobacteria-phage-t4','感染大肠杆菌的肌尾噬菌体经典代表，现行分类名称常写作 Escherichia virus T4。','具有二十面体头部、收缩性尾部和尾纤维，不能脱离宿主细胞独立增殖。','裂解性生活史，利用宿主大肠杆菌完成基因组复制、颗粒装配和释放。','与大肠杆菌相关的肠道、水体及实验系统中可检测到近缘噬菌体。','用于研究 DNA 复制、病毒装配、宿主识别和噬菌体工程。','风险评估必须同时考虑宿主菌、噬菌体宿主范围和遗传改造；“不感染人”不等于实验过程无风险。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/10665/'),
('penicillium-rubens','子囊菌门青霉属成员，许多经典青霉素生产株过去被记作 Penicillium chrysogenum。','形成有隔菌丝和刷状分生孢子梗，孢子易气溶胶化。','好氧，可产生青霉素及多类次级代谢物；工业高产株经历了长期诱变和筛选。','常见于室内环境、食品和腐败有机物。','连接抗生素工业史、次级代谢调控和丝状真菌细胞工厂研究。','非生产环境应控制孢子暴露；代谢产物谱和安全性必须针对具体菌株确认。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/500485/'),
('neurospora-crassa','子囊菌门脉孢菌属经典丝状真菌模式生物，常用株系包括 OR74A。','形成橙色分生孢子和有隔菌丝，可进行有性与无性繁殖。','好氧、营养需求明确，代谢和生长受光照及昼夜节律调控。','常在火烧后的植物材料及富含碳源的环境快速定殖。','“一个基因一种酶”研究的重要材料，现用于遗传学、节律、生物质利用和系统生物学。','常规模式株风险较低，但大量孢子操作需控制吸入和环境扩散。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5141/'),
('schizosaccharomyces-pombe','子囊菌门裂殖酵母纲模式生物，与出芽酵母在演化和细胞分裂方式上差异明显。','杆状单细胞，通过中部形成隔膜并裂殖，而非典型出芽。','兼性厌氧，可发酵糖类；细胞长度和分裂时机受营养与细胞周期检查点控制。','最初与发酵饮品相关，实验室中主要使用标准模式株。','细胞周期、染色体、DNA 修复、表观遗传和细胞极性研究的重要真核模型。','标准实验株通常低风险；遗传改造和大规模培养仍应遵守机构生物安全要求。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/4896/'),
('yarrowia-lipolytica','子囊菌门非传统酵母，旧名 Candida lipolytica 可见于历史文献。','细胞可在酵母型、假菌丝和菌丝样形态间转换。','严格好氧，善于利用脂肪酸、油脂和部分疏水底物，可积累脂质并分泌有机酸。','常见于富含脂质的食品、污水和环境样品。','用于微生物油脂、有机酸、香味化合物和重组蛋白生产，是重要合成生物底盘。','物种层面通常低风险，但底物、产物、改造路径和废液处理需要项目级评估。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/4952/'),
('trichoderma-reesei','子囊菌门木霉属工业丝状真菌，QM6a 及其衍生株是常见研究和生产材料。','形成有隔菌丝和绿色分生孢子，液体培养时表现为不同程度的菌团形态。','好氧，对纤维素相关底物产生强诱导型纤维素酶和半纤维素酶系统。','经典分离株与降解棉质材料相关，生态上参与植物残体利用。','商业纤维素酶生产和木质纤维素生物炼制的核心菌种。','应控制孢子和工业酶暴露；生产性能及代谢物安全性需针对具体衍生株确认。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/51453/'),
('beauveria-bassiana','子囊菌门虫草菌科昆虫病原真菌，物种内宿主范围和毒力差异较大。','产生白色菌丝和疏水性分生孢子，感染昆虫后可在体表形成白色产孢层。','孢子萌发后穿透昆虫表皮并在宿主体内增殖，过程受温湿度显著影响。','存在于土壤、昆虫宿主和植物内生环境。','用于昆虫病原机制、害虫生物防治和植物内生互作研究。','制剂应用需评估非靶标生物、操作者孢子暴露、菌株毒力和环境条件。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/176275/'),
('metarhizium-anisopliae','子囊菌门虫草菌科昆虫病原真菌；传统广义物种已拆分为多个近缘种。','常形成绿色分生孢子，感染昆虫后可在尸体表面产孢。','通过黏附、萌发和酶促穿透昆虫表皮完成感染，也可表现根际定殖特征。','广泛存在于土壤、根际及昆虫宿主相关环境。','用于害虫生防、宿主专一性、毒力因子和根际互作研究。','必须完成分子鉴定和菌株级宿主范围评价，并控制非靶标影响和孢子暴露。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5530/'),
('rhodotorula-toruloides','担子菌门红酵母类产油酵母，历史名称 Rhodosporidium toruloides 仍常见。','通常为红橙色出芽酵母，色素主要与类胡萝卜素积累有关。','严格好氧，可利用多种糖和部分抑制物，在氮限制等条件下积累细胞脂质。','可从植物表面、土壤、水体及富含碳源的环境中分离。','用于微生物油脂、类胡萝卜素和可持续化学品生产研究。','部分红酵母可作为机会性微生物被报道；生产应用需确认菌株身份并控制气溶胶和活细胞释放。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5286/'),
('fusarium-venenatum','子囊菌门镰刀菌属成员，商业真菌蛋白依赖经过安全评价的特定生产株 A3/5。','形成丝状菌丝和镰刀形大分生孢子，连续培养中需控制菌丝形态。','好氧异养，可在受控发酵中快速形成富含蛋白的菌体。','天然来源与土壤相关；食品用途来自特定生产株和严格工艺，而非物种的一般属性。','是真菌蛋白连续发酵、食品质构和替代蛋白研究的重要案例。','不得把生产株安全结论外推到其他镰刀菌；食品工艺还需控制核酸、代谢物和污染。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/56646/'),
('pleurotus-ostreatus','担子菌门侧耳属白腐真菌，中文常称平菇或糙皮侧耳。','形成白色菌丝和侧生扇形子实体，菌褶产生担孢子。','好氧，能够分泌漆酶等氧化酶并降解木质素与多糖组分。','自然生长于阔叶木及其他木质纤维素基质。','兼具食用菌生产、农业废弃物转化、木质素降解和酶资源研究价值。','食用安全与具体栽培品种及生产卫生有关；孢子、高浓度酶和环境释放仍需职业防护。','https://www.ncbi.nlm.nih.gov/datasets/taxonomy/5322/')
) AS v(slug,taxonomy,morphology,physiology,ecology,research,safety,genome_url)
JOIN species s ON s.slug=v.slug
ON CONFLICT(species_id) DO UPDATE SET taxonomy_summary=EXCLUDED.taxonomy_summary,morphology=EXCLUDED.morphology,physiology=EXCLUDED.physiology,ecology=EXCLUDED.ecology,research_value=EXCLUDED.research_value,safety_notes=EXCLUDED.safety_notes,genome_url=EXCLUDED.genome_url,curated_level='featured',reviewed_at=NOW(),updated_at=NOW();

UPDATE species s SET summary=p.taxonomy_summary||p.physiology||p.research_value,updated_at=NOW()
FROM species_profiles p WHERE p.species_id=s.id AND p.curated_level='featured';
