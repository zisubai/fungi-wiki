-- AIM 001. Run in one transaction (the API migration runner provides it).
-- Source tables, page references and editorial decisions: docs/papers/aim-batch-001.
-- GBIF keys identify taxa. Paper names are retained for searches and review.
CREATE TEMP TABLE aim082_paper (
  paper_id integer PRIMARY KEY, doi text UNIQUE NOT NULL, url text NOT NULL,
  title text NOT NULL, authors text NOT NULL, pub_year integer NOT NULL,
  environment text NOT NULL, summary text NOT NULL
) ON COMMIT DROP;

INSERT INTO aim082_paper VALUES
  (52337, '10.4236/aim.2014.416131', 'https://www.scirp.org/journal/paperinformation?paperid=52337', 'Variation of the Consumption of Mushrooms by Pygmies and Bantus in the North of Gabon', 'Hugues Calixte Eyi Ndong; Steeve Mounguengui; Christiane Attéké; Geraldine Obone Ndong', 2014, '加蓬北部社区调查', '论文按八个受访群体统计当地大型真菌的食用记录。调查反映地方利用习惯，不能作为野外鉴定或安全食用依据。'),
  (41290, '10.4236/aim.2013.38A007', 'https://www.scirp.org/journal/paperinformation?paperid=41290', 'Assessment of Factors Influencing Trace Element Content of the Basidiomycetes in the European Part of Russia', 'Anatoly Gorbunov; Sergey Lyapunov; Elizaveta Mochalova; Marina Frontasyeva; Sergey Pavlov', 2013, '俄罗斯欧洲部分的野外样本', '研究比较不同地点和真菌样本中的微量元素。表内数据描述具体样本，不代表该物种具有恒定的富集能力。'),
  (53492, '10.4236/aim.2015.51005', 'https://www.scirp.org/journal/paperinformation?paperid=53492', 'The Influence of Bioproducts on Mycorrhizal Occurrence and Diversity in the Rhizosphere of Strawberry Plants under Controlled Conditions', 'Lidia Sas Paszt; Eligio Malusá; Beata Sumorok; Loredana Canfora; Edyta Derkowska; Sławomir Głuszek', 2015, '草莓根际土壤', '研究比较不同处理下草莓根际土壤的菌根真菌组成。捕获培养检出的物种不能直接解释单菌的促生效果。'),
  (73903, '10.4236/aim.2017.72010', 'https://www.scirp.org/journal/paperinformation?paperid=73903', 'Solid-State Cultivation of Edible Oyster Mushrooms, Pleurotus spp. under Laboratory Conditions', 'Anastasia A. Shnyreva; Elena Y. Kozhevnikova; Artem V. Barkov; Alla V. Shnyreva', 2017, '侧耳属菌株比较试验', '同一研究中不同侧耳属菌株的出菇表现有差异。文中的阴性结果只适用于所测菌株和试验条件。'),
  (81311, '10.4236/aim.2017.712065', 'https://www.scirp.org/journal/paperinformation?paperid=81311', 'Utilization of Ceramic Beads for Edible Mushrooms Cultivation', 'Poyu Huang; Shoji Ohga', 2017, '日本食用菌研究材料', '研究比较两类基质上多种大型真菌的子实体表现。观察到子实体与证明增产是两个不同结论。'),
  (94109, '10.4236/aim.2019.97040', 'https://www.scirp.org/journal/paperinformation?paperid=94109', 'Isolation and Identification of Indigenous Yeasts from “Rabilé”, a Starter Culture Used for Production of Traditional Beer “dolo”, a Condiment in Burkina Faso', 'Iliassou Mogmenga; Yérobessor Dadiré; Marius K. Somda; Ibrahim Keita; Lewis I. Ezeogu; Jerry Ugwuanyi; Alfred S. Traoré', 2019, '布基纳法索传统发酵剂 Rabilé', '作者依据形态和生理生化特征对发酵剂样本中的酵母进行鉴定。检出频率不能用于判断食用安全性或发酵贡献。'),
  (49778, '10.4236/aim.2014.412088', 'https://www.scirp.org/journal/paperinformation?paperid=49778', 'The Evaluation of Bioremediation Potential of a Yeast Collection Isolated from Composting', 'Bianca Trama; João Daniel Santos Fernandes; Geórgia Labuto; Júlio Cézar Franco de Oliveira; Cristina Viana-Niero; Renata C. Pascon; Marcelo A. Vallim', 2014, '巴西圣保罗动物园堆肥', '论文列出了堆肥来源酵母的分类鉴定结果，并对部分材料开展环境研究。物种出现记录不能证明环境修复效果。'),
  (92405, '10.4236/aim.2019.95026', 'https://www.scirp.org/journal/paperinformation?paperid=92405', 'Isolation and Characterization of Endophytic Fungi from Purslane and the Effects of Isolates on the Growth of the Host', 'Mandlaa; Yu Zhang; Yongqing Wan; Ying Tie; Bo Zhang; Ruigang Wang; Guangxia Wang', 2019, '马齿苋组织', '研究对马齿苋内生真菌作形态与序列鉴定，并比较不同分离物对宿主的影响。本批仅记录文中鉴定结果。'),
  (25845, '10.4236/aim.2012.24059', 'https://www.scirp.org/journal/paperinformation?paperid=25845', 'Changes in Microfungal Community in Cherrapunji—The Wettest Patch on Earth as Influenced by Heavy Rain and Soil Degradation', 'Purabi Saikia; Santa Ram Joshi', 2012, '印度乞拉朋齐土壤', '论文分季节记录林地和退化地的土壤真菌组成。检出差异仅反映本次调查，不能断定某种真菌专属于一种生境。'),
  (41297, '10.4236/aim.2013.38A009', 'https://www.scirp.org/journal/paperinformation?paperid=41297', 'Diversity of Filamentous Fungi of Area from Brazilian Caatinga and High-Level Tannase Production Using Mango (Mangifera indica L.) and Surinam Cherry (Eugenia uniflora L.) Leaves under SSF', 'Roberta Cruz; Juliana Silva de Lima; Julyana Cordoville Fonseca; Maria José dos Santos Fernandes; Débora Maria Massa Lima; Gustavo Pereira Duda; Keila Aparecida Moreira; Cristina Maria de Souza Motta', 2013, '巴西伯南布哥州卡廷加土壤', '研究调查巴西卡廷加土壤中的丝状真菌，并比较部分材料的单宁酶表现。本批记录分离物所属分类群和采样季节，不推断物种的产酶水平。'),
  (50115, '10.4236/aim.2014.412094', 'https://www.scirp.org/journal/paperinformation?paperid=50115', 'Comparative Studies on Biodegradative Abilities of Pleurotus ostreatus and P. pulmonarius in Soils Contaminated with Crude and Used Engine Oils', 'Fatuyi Olanipekun Ekundayo', 2014, '油污染土壤模拟试验', '研究比较两种侧耳所对应土壤中石油烃含量的变化。模拟试验结果不能外推为现场修复效果。');

CREATE TEMP TABLE aim082_taxon (
  gbif integer PRIMARY KEY, accepted text UNIQUE NOT NULL, original text UNIQUE NOT NULL,
  phylum text NOT NULL, class_name text NOT NULL, order_name text NOT NULL,
  family text NOT NULL, allow_new boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO aim082_taxon VALUES
  (2536907, 'Armillaria heimii', 'Armillaria heimii', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Physalacriaceae', true),
  (5249287, 'Auricularia cornea', 'Auricularia cornea', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', true),
  (5467112, 'Cantharellus congolensis', 'Cantharellus congolensis', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249558, 'Cantharellus croceifolius', 'Cantharellus croceifolius', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249565, 'Cantharellus defibulatus', 'Cantharellus defibulatus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249604, 'Cantharellus densifolius', 'Cantharellus densifolius', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249526, 'Cantharellus floridulus', 'Cantharellus floridulus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5466926, 'Cantharellus goossensiae', 'Cantharellus goossensiae', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249569, 'Cantharellus isabellinus', 'Cantharellus isabellinus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249535, 'Cantharellus luteopunctatus', 'Cantharellus luteopunctatus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5467054, 'Cantharellus microcibarius', 'Cantharellus microcibarius', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (7572245, 'Afrocantharellus platyphyllus', 'Cantharellus platyphyllus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5467169, 'Cantharellus ruber', 'Cantharellus ruber', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (7241866, 'Cantharellus rufopunctatus', 'Cantharellus rufopunctatus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5249533, 'Cantharellus subincarnatus', 'Cantharellus subincarnatus', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (5246358, 'Favolus tenuiculus', 'Favolus tenuiculus', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', true),
  (3320198, 'Gerronema hungo', 'Gerronema hungo', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Marasmiaceae', true),
  (3342980, 'Gymnopilus zenkeri', 'Gymnopilus zenkeri', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hymenogastraceae', true),
  (2530983, 'Laccaria amethystina', 'Laccaria amethystina', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', true),
  (7504138, 'Lactifluus gymnocarpus', 'Lactarius gymnocarpus', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', true),
  (3364127, 'Lentinus brunneofloccosus', 'Lentinus brunneofloccosus', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', true),
  (2545411, 'Pleurotus tuber-regium', 'Lentinus tuber-regium', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (7243729, 'Marasmius bekolacongoli', 'Marasmius bekolacongoli', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Marasmiaceae', true),
  (7836152, 'Neonothopanus hygrophanus', 'Nothopanus hygrophanus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Omphalotaceae', true),
  (3359065, 'Russula pseudocarmesina', 'Russula pseudocarmesina', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', true),
  (3347384, 'Termitomyces fuliginosus', 'Termitomyces fuliginosus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (2530634, 'Termitomyces globulus', 'Termitomyces globulus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (2530619, 'Termitomyces mammiformis', 'Termitomyces mammiformis', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (2530625, 'Termitomyces microcarpus', 'Termitomyces microcarpus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (2530596, 'Termitomyces robustus', 'Termitomyces robustus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (3347354, 'Termitomyces striatus', 'Termitomyces striatus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (3320673, 'Trogia infundibuliformis', 'Trogia infundibuliformis', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Marasmiaceae', true),
  (5241445, 'Volvariella volvacea', 'Volvariella volvacea', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pluteaceae', false),
  (5954958, 'Boletus edulis', 'Boletus edulis', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', true),
  (5249504, 'Cantharellus cibarius', 'Cantharellus cibarius', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Hydnaceae', true),
  (9141390, 'Leccinum scabrum', 'Leccinum scabrum', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', true),
  (2524513, 'Leccinum aurantiacum', 'Leccinum aurantiacum', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', true),
  (7777157, 'Suillus luteus', 'Suillus luteus', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', true),
  (2551415, 'Russula vesca', 'Russula vesca', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', true),
  (8122710, 'Lactarius torminosus', 'Lactarius torminosus', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', true),
  (5240002, 'Paxillus involutus', 'Paxillus involutus', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Paxillaceae', true),
  (5243458, 'Agaricus campestris', 'Agaricus campestris', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', true),
  (12203831, 'Entrophospora claroidea', 'Claroideoglomus claroideum', 'Glomeromycota', 'Glomeromycetes', 'Entrophosporales', 'Entrophosporaceae', true),
  (8375208, 'Rhizophagus fasciculatus', 'Rhizophagus fasciculatus', 'Glomeromycota', 'Glomeromycetes', 'Glomerales', 'Glomeraceae', true),
  (7578300, 'Funneliformis mosseae', 'Funneliformis mosseae', 'Glomeromycota', 'Glomeromycetes', 'Glomerales', 'Glomeraceae', true),
  (3311399, 'Scutellospora dipurpurescens', 'Scutellospora dipurpurescens', 'Glomeromycota', 'Glomeromycetes', 'Diversisporales', 'Gigasporaceae', true),
  (2526599, 'Pleurotus djamor', 'Pleurotus djamor', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (7830030, 'Pleurotus cornucopiae', 'Pleurotus cornucopiae', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (2526494, 'Pleurotus calyptratus', 'Pleurotus calyptratus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (2526556, 'Pleurotus cystidiosus', 'Pleurotus cystidiosus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (9075265, 'Pleurotus eryngii', 'Pleurotus eryngii', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (2526564, 'Pleurotus dryinus', 'Pleurotus dryinus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', true),
  (2526530, 'Pleurotus ostreatus', 'Pleurotus ostreatus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', false),
  (7584583, 'Agrocybe cylindrica', 'Agrocybe cylindrica', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', true),
  (2530653, 'Hypsizygus marmoreus', 'Hypsizygus marmoreus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (2534085, 'Pholiota adiposa', 'Pholiota adiposa', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', true),
  (9751347, 'Pholiota microspora', 'Pholiota microspora', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', true),
  (2550247, 'Sparassis crispa', 'Sparassis crispa', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Sparassidaceae', true),
  (2537743, 'Lentinula edodes', 'Lentinula edodes', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Omphalotaceae', false),
  (2540800, 'Grifola frondosa', 'Grifola frondosa', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Grifolaceae', false),
  (5248508, 'Hericium erinaceus', 'Hericium erinaceus', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', false),
  (3480324, 'Candida heliconiae', 'Candida heliconiae', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Debaryomycetaceae', true),
  (9647896, 'Rhodosporidiobolus odoratus', 'Sporobolomyces odoratus', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales', 'Sporidiobolaceae', true),
  (3479491, 'Pichia kluyveri', 'Pichia kluyveri', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (3479472, 'Pichia heedii', 'Pichia heedii', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (8243290, 'Candida olivae', 'Candida olivae', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Debaryomycetaceae', true),
  (2556470, 'Rhodotorula glutinis', 'Rhodotorula glutinis', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales', 'Sporidiobolaceae', true),
  (2599491, 'Debaryomyces hansenii', 'Debaryomyces hansenii', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', false),
  (2597616, 'Penicillium ochrochloron', 'Penicillium ochrochloron', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597873, 'Penicillium chermesinum', 'Penicillium indicum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597594, 'Penicillium citreonigrum', 'Penicillium citreonigrum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (3385789, 'Absidia spinosa', 'Absidia spinosa', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Cunninghamellaceae', true),
  (2597693, 'Penicillium nalgiovense', 'Penicillium nalgiovense', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597936, 'Penicillium brevicompactum', 'Penicillium brevicompactum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5260171, 'Penicillium sacculum', 'Penicillium sacculum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5251362, 'Trichoderma koningii', 'Trichoderma koningii', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Hypocreaceae', true),
  (5251352, 'Trichoderma harzianum', 'Trichoderma harzianum', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Hypocreaceae', false),
  (2597897, 'Talaromyces flavus', 'Talaromyces flavus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597822, 'Penicillium osmophilum', 'Eupenicillium osmophilum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2569088, 'Gibellulopsis nigrescens', 'Verticillium nigrescens', 'Ascomycota', 'Sordariomycetes', 'Glomerellales', 'Plectosphaerellaceae', true),
  (7585530, 'Sarocladium terricola', 'Acremonium terricola', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Sarocladiaceae', true),
  (5259902, 'Aspergillus aculeatus', 'Aspergillus aculeatus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259983, 'Aspergillus stromatoides', 'Aspergillus stromatoides', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5260043, 'Aspergillus tamarii', 'Aspergillus tamarii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (9693852, 'Arcopilus cupreus', 'Chaetomium cupreum', 'Ascomycota', 'Sordariomycetes', 'Sordariales', 'Chaetomiaceae', true),
  (2616087, 'Curvularia pallescens', 'Curvularia pallescens', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (3450284, 'Acremonium murorum', 'Gliomastix murorum', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Bionectriaceae', true),
  (2558212, 'Gongronella butleri', 'Gongronella butleri', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Cunninghamellaceae', true),
  (10749288, 'Penicillium adametzii', 'Penicillium adametzii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597954, 'Penicillium aurantiogriseum', 'Penicillium aurantiogriseum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597714, 'Penicillium canescens', 'Penicillium canescens', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597979, 'Penicillium decumbens', 'Penicillium decumbens', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597849, 'Penicillium glabrum', 'Penicillium glabrum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597977, 'Penicillium implicatum', 'Penicillium implicatum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (10737715, 'Penicillium janczewskii', 'Penicillium janczewskii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597952, 'Penicillium lanosum', 'Penicillium lanosum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597661, 'Penicillium lapidosum', 'Penicillium lapidosum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597919, 'Penicillium lividum', 'Penicillium lividum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597698, 'Penicillium melinii', 'Penicillium melinii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (4910993, 'Penicillium montanense', 'Penicillium montanense', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597950, 'Penicillium oxalicum', 'Penicillium oxalicum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (8270454, 'Penicillium pinophilum', 'Penicillium pinophilum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597585, 'Penicillium purpurogenum', 'Penicillium purpurogenum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597648, 'Penicillium restrictum', 'Penicillium restrictum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597887, 'Penicillium spinulosum', 'Penicillium spinulosum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (8155988, 'Talaromyces verruculosus', 'Penicillium verruculosum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2598018, 'Penicillium vulpinum', 'Penicillium vulpinum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (10713423, 'Penicillium waksmanii', 'Penicillium waksmanii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true);

CREATE TEMP TABLE aim082_observation (
  paper_id integer REFERENCES aim082_paper, gbif integer REFERENCES aim082_taxon,
  locator text NOT NULL, finding text NOT NULL, PRIMARY KEY (paper_id, gbif)
) ON COMMIT DROP;

INSERT INTO aim082_observation VALUES
  (25845, 2569088, '表 2，第 462 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597585, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597693, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597822, '表 2，第 462 页', '作者在乞拉朋齐的林地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597849, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597897, '表 2，第 462 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597936, '表 2，第 461 页', '作者在乞拉朋齐的林地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 2597979, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 3385789, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 5251352, '表 2，第 462 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 5251362, '表 2，第 462 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 5260171, '表 2，第 461 页', '作者在乞拉朋齐的林地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 8155988, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 8270454, '表 2，第 461 页', '作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。'),
  (25845, 10737715, '表 2，第 461 页', '作者在乞拉朋齐的林地土样中记录到该菌，列出了分季节的相对丰度。'),
  (41290, 2524513, '表 1，第 39 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 11。学名采用正文拼写。'),
  (41290, 2526530, '表 3，第 41 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 21。'),
  (41290, 2551415, '表 2，第 40 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 15。'),
  (41290, 5240002, '表 2，第 40 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 22。'),
  (41290, 5243458, '表 5，第 43 页', '作者比较了不同采集地点的该菌样本中多种微量元素的富集系数。'),
  (41290, 5249504, '表 2，第 40 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 17。'),
  (41290, 5954958, '表 1，第 39 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 29。'),
  (41290, 7777157, '表 1，第 39 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 17。'),
  (41290, 8122710, '表 2，第 40 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 6。'),
  (41290, 9141390, '表 1，第 39 页', '俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 20。'),
  (41297, 2558212, '表 1，第 55 页', '巴西卡廷加土壤调查在雨季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597585, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597594, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597648, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597661, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597698, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597714, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597849, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597887, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597919, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597950, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597952, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597954, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597977, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2597979, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2598018, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 2616087, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 3450284, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 4910993, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 5259902, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 5259983, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 5260043, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 7585530, '表 1，第 55 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 8155988, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 8270454, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 9693852, '表 1，第 55 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 10713423, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 10737715, '表 1，第 56 页', '巴西卡廷加土壤调查在雨季和旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (41297, 10749288, '表 1，第 56 页', '巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。'),
  (49778, 2556470, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录将 UED 498 归入该种。表中的分类记录不能证明修复能力。'),
  (49778, 2599491, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录将 USM 399、404、405 和 406 归入该种。表中的分类记录不能证明修复能力。'),
  (49778, 3479472, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录将 ULP 475 归入该种。表中的分类记录不能证明修复能力。'),
  (49778, 3479491, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录将 ULP 385、387、393 和 394 归入该种。表中的分类记录不能证明修复能力。'),
  (49778, 8243290, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录将 USM 418 归入该种。表中的分类记录不能证明修复能力。'),
  (50115, 2526530, '表 1 与结论，第 853、854 页', '油污染土壤模拟试验中，作者报告糙皮侧耳组的石油烃含量下降。结果限于实验体系，未验证现场修复效果。'),
  (52337, 2530596, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2530619, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2530625, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2530634, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2530983, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 2 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2536907, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 4 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 2545411, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3320198, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3320673, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 6 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3342980, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 3 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3347354, '表 3，第 1219 页', '调查同时列出原种与种下类型，合并为一个物种记录。这项调查不构成食用安全鉴定。'),
  (52337, 3347384, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3359065, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 2 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 3364127, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5241445, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 3 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5246358, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249287, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 7 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249526, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 7 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249533, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 7 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249535, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 7 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249558, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249565, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249569, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5249604, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 8 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5466926, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5467054, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 7 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5467112, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 5467169, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 7241866, '表 3，第 1219 页', '表中两个变种均有食用记录，按一个物种收录。这项调查不构成食用安全鉴定。'),
  (52337, 7243729, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 7504138, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 7572245, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 5 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (52337, 7836152, '表 3，第 1219 页', '加蓬北部的八个受访群体中，有 3 个报告食用该菌。这项调查不构成食用安全鉴定。'),
  (53492, 3311399, '表 3，第 45 页', '草莓根际土壤的捕获培养调查中，仅有机厩肥组记录到该菌。调查未单独验证其促生作用。'),
  (53492, 7578300, '表 3，第 45 页', '草莓根际土壤的捕获培养调查中，七个处理组记录到该菌。调查未单独验证其促生作用。'),
  (53492, 8375208, '表 3，第 45 页', '草莓根际土壤的捕获培养调查中，对照组等四组记录到该菌。调查未单独验证其促生作用。'),
  (53492, 12203831, '表 3，第 45 页', '草莓根际土壤的捕获培养调查中，全部十组均记录到该菌。调查未单独验证其促生作用。'),
  (73903, 2526494, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '野生来源的 C-1 和 1935 在该研究中仅出现一潮子实体。'),
  (73903, 2526530, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '研究区分了商业菌株 N001 和野生来源菌株 H-5，分别记录了两潮子实体的表现。'),
  (73903, 2526556, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '作者在 AG 55/466 的一组试验中观察到两潮成熟子实体。'),
  (73903, 2526564, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', 'AGI/467 在该试验中未形成子实体，结论限于所测材料。'),
  (73903, 2526599, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '菌株 1526 在两组试验中仅有一组形成子实体。'),
  (73903, 7830030, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '作者在 H-14 菌株的两组试验中均记录到两潮子实体。'),
  (73903, 9075265, '表 1、表 2、表 3 及讨论，第 127、130、131、132 页', '商业菌株 H-7 在该试验中未形成子实体，不能据此推断该物种普遍不出菇。'),
  (81311, 2526530, '表 1（Q）、图 2（q），第 855、857 页', '论文图 2（q）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 2530653, '表 1（I）、图 2（i），第 855、857 页', '论文图 2（i）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 2534085, '表 1（L）、图 2（l），第 855、857 页', '论文图 2（l）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 2537743, '表 1（J）、图 2（j），第 855、857 页', '论文图 2（j）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 2540800, '表 1（G）、图 2（g），第 855、857 页', '论文图 2（g）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。原文拼作 Glifola frondosa，名称按属名校正。'),
  (81311, 2550247, '表 1（T）、图 2（t），第 855、857 页', '论文图 2（t）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 5248508, '表 1（H）、图 2（h），第 855、857 页', '论文图 2（h）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 7584583, '表 1（A）、图 2（a），第 855、857 页', '论文图 2（a）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 7830030, '表 1（N）、图 2（n），第 855、857 页', '论文图 2（n）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 9075265, '表 1（P）、图 2（p），第 855、857 页', '论文图 2（p）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (81311, 9751347, '表 1（M）、图 2（m），第 855、857 页', '论文图 2（m）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。'),
  (92405, 2597594, '第 3.1 节，第 441、443 页', '作者将马齿苋内生真菌分离物 K 和 N 鉴定为该种。记录限于这些分离物。'),
  (92405, 2597616, '第 3.1 节，第 441、443 页', '作者将马齿苋内生真菌分离物 I 鉴定为该种。记录限于这些分离物。'),
  (92405, 2597873, '第 3.1 节，第 441、443 页', '作者将马齿苋内生真菌分离物 M 鉴定为该种。记录限于这些分离物。'),
  (94109, 3480324, '结果及图 2，第 651、653 页', '作者对传统发酵剂 Rabilé 中的酵母进行表型鉴定，归为该种的分离物占比为 12%。未据此判断食用安全性。'),
  (94109, 9647896, '结果及图 2，第 651、653 页', '作者对传统发酵剂 Rabilé 中的酵母进行表型鉴定，归为该种的分离物占比为 2%。未据此判断食用安全性。');

-- Resolve all candidates before writing. A name collision, strain-specific match,
-- or competing GBIF mapping must never silently retarget a paper.
CREATE TEMP TABLE aim082_target ON COMMIT DROP AS
WITH candidates AS (
  SELECT t.*, replace(lower(t.accepted),' ','-') AS slug,
         'GBIF:' || t.gbif AS taxonomy_source
  FROM aim082_taxon t
), matches AS (
  SELECT c.gbif, s.id,
    s.organism_type = 'fungi' AND nullif(btrim(s.strain_number),'') IS NULL
      AND (lower(btrim(s.latin_name)) IN (lower(c.accepted),lower(c.original))
           OR tx.source = c.taxonomy_source) AS compatible
  FROM candidates c
  JOIN species s ON lower(btrim(s.latin_name)) IN (lower(c.accepted),lower(c.original))
    OR lower(s.slug) IN (c.slug,replace(lower(c.original),' ','-'))
    OR EXISTS (
      SELECT 1 FROM species_aliases a WHERE a.species_id=s.id
      AND lower(btrim(a.alias_name)) IN (lower(c.accepted),lower(c.original))
    )
    OR EXISTS (
      SELECT 1 FROM species_source_records r WHERE r.species_id=s.id
      AND ((r.source_name='GBIF' AND r.external_id=c.gbif::text)
        OR r.raw_payload->>'gbif_species_key'=c.gbif::text)
    )
    OR EXISTS (SELECT 1 FROM taxonomies x WHERE x.id=s.taxonomy_id AND x.source=c.taxonomy_source)
  LEFT JOIN taxonomies tx ON tx.id=s.taxonomy_id
)
SELECT c.*, coalesce(m.id,gen_random_uuid()) AS species_id, m.id IS NULL AS is_new
FROM candidates c LEFT JOIN matches m ON m.gbif=c.gbif
WHERE (m.id IS NULL AND c.allow_new)
   OR (m.compatible AND NOT EXISTS (
        SELECT 1 FROM matches other WHERE other.gbif=m.gbif AND other.id<>m.id
      ));

-- Use the paper with the lowest ID as a deterministic starting point for a
-- draft, retaining all observations independently below.
INSERT INTO taxonomies (kingdom,phylum,class_name,order_name,family,genus,species_epithet,full_path,source)
SELECT 'Fungi',t.phylum,t.class_name,t.order_name,t.family,split_part(t.accepted,' ',1),
       split_part(t.accepted,' ',2),
       concat_ws('; ','Fungi',t.phylum,t.class_name,t.order_name,t.family,split_part(t.accepted,' ',1),t.accepted),
       t.taxonomy_source
FROM aim082_target t
WHERE t.is_new AND NOT EXISTS (SELECT 1 FROM taxonomies x WHERE x.source=t.taxonomy_source);

INSERT INTO species (id,slug,latin_name,organism_type,taxonomy_id,source_environment,summary,status)
SELECT DISTINCT ON (t.gbif) t.species_id,t.slug,t.accepted,'fungi',x.id,p.environment,o.finding,'draft'
FROM aim082_target t
JOIN taxonomies x ON x.source=t.taxonomy_source
JOIN aim082_observation o USING (gbif)
JOIN aim082_paper p USING (paper_id)
WHERE t.is_new
ORDER BY t.gbif,p.paper_id,x.id;

INSERT INTO species_aliases (species_id,alias_name,alias_type,source)
SELECT species_id,original,'synonym',taxonomy_source
FROM aim082_target WHERE is_new AND accepted<>original;

-- Canonicalize DOI case, whitespace and the usual resolver prefixes.
CREATE TEMP TABLE aim082_doi ON COMMIT DROP AS
SELECT id, regexp_replace(lower(btrim(doi)), '^(https?://(dx[.])?doi[.]org/|doi:[[:space:]]*)', '') AS normalized
FROM literatures WHERE nullif(btrim(doi),'') IS NOT NULL;

WITH added AS (
  INSERT INTO literatures (title,authors,journal,publication_year,doi,source_url,abstract,source_type)
  SELECT p.title,p.authors,'Advances in Microbiology',p.pub_year,p.doi,p.url,p.summary,'paper'
  FROM aim082_paper p
  WHERE NOT EXISTS (SELECT 1 FROM aim082_doi d WHERE d.normalized=lower(p.doi))
    AND EXISTS (SELECT 1 FROM aim082_observation o JOIN aim082_target t USING(gbif)
                WHERE o.paper_id=p.paper_id)
  RETURNING id,doi
)
INSERT INTO aim082_doi SELECT id,lower(doi) FROM added;

-- Never republish previously reviewed content. Published entries get only
-- a private source record, since every evidence on a published species is public.
WITH pending AS (
  SELECT t.species_id,t.gbif,t.original,p.doi,p.url,o.locator,o.finding,
         ref.id AS literature_id
  FROM aim082_target t
  JOIN species s ON s.id=t.species_id
  JOIN aim082_observation o USING (gbif)
  JOIN aim082_paper p USING (paper_id)
  JOIN LATERAL (
    SELECT id FROM aim082_doi WHERE normalized=lower(p.doi) ORDER BY id LIMIT 1
  ) ref ON true
  WHERE NOT EXISTS (
    SELECT 1 FROM evidences e JOIN aim082_doi d ON d.id=e.literature_id
    WHERE e.species_id=t.species_id AND d.normalized=lower(p.doi)
      -- Rehydrate source metadata for drafts already imported on schema 019.
      AND e.conclusion <> o.finding || '（' || o.locator || '）'
  )
), added AS (
  INSERT INTO species_source_records
    (species_id,source_name,external_id,source_url,original_scientific_name,localized_summary,raw_payload,retrieved_at)
  SELECT species_id,'SCIRP AIM',lower(doi)||'#'||gbif,url,original,finding,
         jsonb_build_object('batch','aim-001','doi',doi,'gbif_species_key',gbif,
                            'locator',locator,'literature_id',literature_id,
                            'review_status','pending'), DATE '2026-12-14'
  FROM pending
  ON CONFLICT (source_name,external_id) DO NOTHING
  RETURNING species_id,raw_payload,localized_summary
)
INSERT INTO evidences (species_id,literature_id,conclusion,evidence_level,evidence_score)
SELECT a.species_id,(a.raw_payload->>'literature_id')::uuid,
       a.localized_summary || '（' || (a.raw_payload->>'locator') || '）','low',0
FROM added a JOIN species s ON s.id=a.species_id
WHERE s.status='draft'
  AND NOT EXISTS (
    SELECT 1 FROM evidences e JOIN aim082_doi d ON d.id=e.literature_id
    WHERE e.species_id=a.species_id AND d.normalized=lower(a.raw_payload->>'doi')
  );
