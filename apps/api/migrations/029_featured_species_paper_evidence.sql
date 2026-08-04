-- 为 20 个精品条目补充经 DOI/PMID 核验的论文证据。
-- abstract 保存编辑性中文摘要与极短原文摘录，不复制论文摘要全文。
CREATE TEMP TABLE seed_paper_evidence_029 (
    slug TEXT,
    title TEXT,
    authors TEXT,
    journal TEXT,
    publication_year INTEGER,
    doi TEXT,
    pmid TEXT,
    editorial_summary TEXT,
    short_quote TEXT,
    conclusion TEXT,
    evidence_score NUMERIC(5,2)
) ON COMMIT DROP;

INSERT INTO seed_paper_evidence_029 VALUES
('saccharomyces-cerevisiae','The reference genome sequence of Saccharomyces cerevisiae: then and now','Stacia R. Engel et al.','G3: Genes, Genomes, Genetics',2014,'10.1534/g3.113.008995','24374639','论文回顾并更新 S288C 参考基因组，说明酿酒酵母是首个完成全基因组测序的真核生物，持续维护的参考注释支撑遗传学与系统生物学研究。','The genome of the budding yeast Saccharomyces cerevisiae was the first completely sequenced from a eukaryote.','S288C 是酿酒酵母的重要参考株；基因组与注释结论不能无条件外推到所有工业或环境分离株。',92),
('escherichia-coli-k12','The Complete Genome Sequence of Escherichia coli K-12','Frederick R. Blattner et al.','Science',1997,'10.1126/science.277.5331.1453','9278503','论文报告大肠杆菌 K-12 的完整基因组序列，为基因功能、代谢网络和工程改造建立了参考坐标。','The 4,639,221-base pair sequence of Escherichia coli K-12 is presented.','K-12 的完整参考基因组支持其作为模式细菌和工程底盘的研究价值，但不代表致病性大肠杆菌谱系。',95),
('rhizobium-leguminosarum','The genome of Rhizobium leguminosarum has recognizable core and accessory components','J. Peter W. Young et al.','Genome Biology',2006,'10.1186/gb-2006-7-4-r34','16640791','论文解析 R. leguminosarum bv. viciae 3841 的染色体和六个质粒，显示共生相关能力与可变基因组组分密切相关。','The 7.75 Mb genome comprises a circular chromosome and six circular plasmids.','该菌的固氮共生能力需要结合具体生物型、共生质粒与宿主兼容性判断。',91),
('lactiplantibacillus-plantarum','Lactiplantibacillus plantarum–Nomad and Ideal Probiotic','Mario Fidanza, Pinaki Panigrahi, Tobias R. Kollmann','Frontiers in Microbiology',2021,'10.3389/fmicb.2021.712236','34671351','综述总结植物乳植杆菌的生态适应性、代谢灵活性及潜在益生应用，同时强调不同菌株之间存在功能差异。','L. plantarum exhibits an ecological and metabolic flexibility.','植物乳植杆菌具有较强生态和代谢适应性；具体益生功效仍必须由菌株级临床或功能证据支持。',86),
('aspergillus-niger','How a fungus shapes biotechnology: 100 years of Aspergillus niger research','Timothy C. Cairns, Christian Nai, Vera Meyer','Fungal Biology and Biotechnology',2018,'10.1186/s40694-018-0054-5','30288312','综述梳理黑曲霉在有机酸、酶制剂和工业生物技术中的长期应用，并讨论细胞工厂研究与安全评价。','A. niger has been a mainstay of industrial biotechnology.','黑曲霉是重要工业细胞工厂，但产物谱和安全性必须落实到生产菌株与工艺。',90),
('trichoderma-harzianum','Biology and biotechnology of Trichoderma','André Schuster, Monika Schmoll','Applied Microbiology and Biotechnology',2010,'10.1007/s00253-010-2632-1','20461510','综述总结木霉属的土壤定殖、竞争、底物降解、生物防治及工业酶应用；属级规律可用于解释哈茨木霉，但不能代替菌株试验。','They are known as successful colonizers of their habitats.','哈茨木霉的拮抗和生防潜力有文献基础，但实际效力、宿主范围及非靶标影响具有菌株差异。',82),
('komagataella-phaffii','Protein expression in Pichia pastoris: recent achievements and perspectives for heterologous protein production','Mudassar Ahmad, Melanie Hirz, Harald Pichler, Helmut Schwab','Applied Microbiology and Biotechnology',2014,'10.1007/s00253-014-5732-5','24743983','综述总结旧称 Pichia pastoris 的表达系统优势，包括高细胞密度培养、可调控启动子以及胞内或分泌表达。','Pichia pastoris is an established protein expression host.','Komagataella phaffii 是成熟的重组蛋白表达宿主，具体产量仍取决于宿主株、构建和发酵条件。',91),
('methanocaldococcus-jannaschii','Complete genome sequence of the methanogenic archaeon, Methanococcus jannaschii','Carol J. Bult et al.','Science',1996,'10.1126/science.273.5278.1058','8688087','论文报告嗜热产甲烷古菌 M. jannaschii 的完整基因组，是理解古菌独特遗传系统与高温适应的重要基础。','The complete 1.66-megabase genome sequence of the archaeon Methanococcus jannaschii is reported.','该物种的参考基因组支持古菌和极端环境研究；培养结论需对应严格厌氧、高温的特定菌株。',95),
('haloferax-volcanii','The complete genome sequence of Haloferax volcanii DS2, a model archaeon','Alan L. Hartman et al.','PLoS ONE',2010,'10.1371/journal.pone.0009605','20333302','论文给出模式古菌 H. volcanii DS2 的完整基因组，完善了遗传操作、比较基因组和高盐适应研究的参考基础。','We report the complete genome sequence of Haloferax volcanii DS2.','DS2 完整基因组与成熟遗传工具共同支持其模式古菌地位；实验必须维持适合的高盐条件。',93),
('enterobacteria-phage-t4','Bacteriophage T4 genome','Elizabeth S. Miller et al.','Microbiology and Molecular Biology Reviews',2003,'10.1128/MMBR.67.1.86-156.2003','12626685','论文系统整理 T4 基因组、编码能力、复制、装配和宿主相互作用，是该噬菌体研究的综合参考。','T4 has provided countless contributions to the paradigms of genetics and biochemistry.','T4 是研究 DNA 复制与病毒装配的经典裂解性噬菌体；风险评估还需同时考虑宿主菌。',94),
('penicillium-rubens','Fleming’s penicillin producing strain is not Penicillium chrysogenum but P. rubens','Jos Houbraken, Jens C. Frisvad, Robert A. Samson','IMA Fungus',2011,'10.5598/imafungus.2011.02.01.12','22679592','系统发育和代谢物分析表明，Fleming 的经典产青霉素菌株及多个重要生产株应归入 P. rubens，而非传统名称 P. chrysogenum。','Fleming’s penicillin producing strain is not Penicillium chrysogenum but P. rubens.','经典青霉素生产史与 P. rubens 密切相关；产能和代谢物安全性仍是菌株级属性。',92),
('neurospora-crassa','The genome sequence of the filamentous fungus Neurospora crassa','James E. Galagan et al.','Nature',2003,'10.1038/nature01554','12712197','论文发布粗糙脉孢菌高质量基因组草图，并从基因组层面分析其遗传学、代谢、生殖和真菌生物学特征。','Neurospora crassa is a central organism in the history of twentieth-century genetics.','参考基因组进一步确立粗糙脉孢菌作为丝状真菌遗传学模式生物的价值。',94),
('schizosaccharomyces-pombe','The genome sequence of Schizosaccharomyces pombe','Valerie Wood et al.','Nature',2002,'10.1038/nature724','11859360','论文报告裂殖酵母参考基因组，揭示其基因组成及与其他真核生物的保守关系，为细胞周期和染色体研究提供基础。','We report here the complete genome sequence of the fission yeast Schizosaccharomyces pombe.','完整基因组支持裂殖酵母作为细胞周期、染色体和 DNA 修复模式系统。',95),
('yarrowia-lipolytica','Engineering Yarrowia lipolytica for Use in Biotechnological Applications: A Review of Major Achievements and Recent Innovations','Catherine Madzak','Molecular Biotechnology',2018,'10.1007/s12033-018-0093-4','29943148','综述总结解脂耶氏酵母的遗传工具、异源蛋白表达、分泌和工程应用，说明其已成为重要的非传统酵母底盘。','Y. lipolytica is now a recognized system for expressing heterologous genes.','解脂耶氏酵母具备工程底盘价值，油脂利用、产物合成和安全边界应按菌株及项目验证。',88),
('trichoderma-reesei','Genome sequencing and analysis of the biomass-degrading fungus Trichoderma reesei','Diego Martinez et al.','Nature Biotechnology',2008,'10.1038/nbt1403','18454138','论文解析里氏木霉基因组及其碳水化合物活性酶体系，解释这一工业菌在纤维素和半纤维素酶生产中的核心地位。','T. reesei is the main industrial source of cellulases and hemicellulases.','里氏木霉具有明确的工业纤维素酶生产价值，但表达能力受具体生产株和诱导条件影响。',95),
('beauveria-bassiana','Genomic perspectives on the evolution of fungal entomopathogenicity in Beauveria bassiana','Guohua Xiao et al.','Scientific Reports',2012,'10.1038/srep00483','22761991','比较基因组研究分析球孢白僵菌的昆虫致病相关基因与趋同演化，为其广宿主范围和生物农药应用提供分子依据。','The ascomycete fungus Beauveria bassiana is a pathogen of hundreds of insect species.','球孢白僵菌具有昆虫病原和生防潜力，实际应用必须进行菌株毒力及非靶标风险评估。',93),
('metarhizium-anisopliae','The genome sequence of the biocontrol fungus Metarhizium anisopliae and comparative genomics of Metarhizium species','Julie A. Pattemore et al.','BMC Genomics',2014,'10.1186/1471-2164-15-660','25102932','论文发布绿僵菌基因组并开展属内比较，讨论与致病力、生产性状和生物防治菌株筛选相关的基因组信息。','Metarhizium anisopliae is an important fungal biocontrol agent of insect pests.','绿僵菌的生防用途有基因组证据支持，但传统广义物种中的菌株身份和宿主范围必须复核。',92),
('rhodotorula-toruloides','Genome sequence of the oleaginous yeast Rhodotorula toruloides strain CGMCC 2.1609','Christine Sambles et al.','Genomics Data',2017,'10.1016/j.gdata.2017.05.009','28560168','论文发布产油红酵母 CGMCC 2.1609 的基因组，指出其在氮限制条件下积累脂质并具有生物柴油等生物制造潜力。','The basidiomycete red yeast is known to produce high quantities of lipids.','R. toruloides 具有产油底盘潜力；脂质积累水平是培养条件和菌株共同决定的性状。',89),
('fusarium-venenatum','Safety assays and nutritional values of mycoprotein produced by Fusarium venenatum IR372C from date waste as substrate','Fataneh Hashempour-Baltork et al.','Journal of the Science of Food and Agriculture',2020,'10.1002/jsfa.10483','32406520','研究在枣加工副产物培养基上培养 F. venenatum IR372C，并对所得真菌蛋白的营养组成、毒素、过敏和重金属等安全指标进行检测。','The safety and nutritional issues of produced mycoprotein were investigated.','特定 IR372C 菌株可用于真菌蛋白安全与营养研究；结果不能外推至所有镰刀菌或未经评价的菌株。',88),
('pleurotus-ostreatus','Inactivation of a Pleurotus ostreatus versatile peroxidase-encoding gene (mnp2) results in reduced lignin degradation','Tomer M. Salame et al.','Environmental Microbiology',2014,'10.1111/1462-2920.12279','24119015','基因失活实验显示 mnp2 编码的多功能过氧化物酶参与糙皮侧耳的木质素降解，为白腐功能提供直接实验依据。','Lignin biodegradation by white-rot fungi is pivotal to the earth’s carbon cycle.','mnp2 失活降低木质素降解，支持糙皮侧耳参与木质纤维素转化的功能结论。',94);

INSERT INTO literatures(title,authors,journal,publication_year,doi,pmid,source_url,abstract,source_type)
SELECT p.title,p.authors,p.journal,p.publication_year,p.doi,p.pmid,
       'https://doi.org/'||p.doi,
       '编辑性中文摘要：'||p.editorial_summary||E'\n短摘录（原文）：“'||p.short_quote||'”',
       'paper'
FROM seed_paper_evidence_029 p
WHERE NOT EXISTS (SELECT 1 FROM literatures l WHERE lower(l.doi)=lower(p.doi));

INSERT INTO evidences(species_id,function_tag_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT s.id,
       (SELECT sf.function_tag_id FROM species_functions sf WHERE sf.species_id=s.id ORDER BY sf.confidence_score DESC NULLS LAST LIMIT 1),
       l.id,p.conclusion,'high',p.evidence_score
FROM seed_paper_evidence_029 p
JOIN species s ON s.slug=p.slug
JOIN literatures l ON lower(l.doi)=lower(p.doi)
WHERE NOT EXISTS (
    SELECT 1 FROM evidences e
    WHERE e.species_id=s.id AND e.literature_id=l.id
);

