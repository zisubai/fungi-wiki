-- AIM 002. Run in one transaction (the API migration runner provides it).
-- Source tables, page references and editorial decisions: docs/papers/aim-batch-002.
-- GBIF keys identify taxa. Paper names are retained for searches and review.
CREATE TEMP TABLE aim083_paper (
  paper_id integer PRIMARY KEY, doi text UNIQUE NOT NULL, url text NOT NULL,
  title text NOT NULL, authors text NOT NULL, pub_year integer NOT NULL,
  environment text NOT NULL, summary text NOT NULL
) ON COMMIT DROP;

INSERT INTO aim083_paper VALUES
  (84342, '10.4236/aim.2018.84022', 'https://www.scirp.org/journal/paperinformation?paperid=84342', 'Indoor Air Mycological Survey and Occupational Exposure in Libraries in Mato Grosso-Central Region—Brazil', 'Diniz Pereira Leite Júnior; Ronaldo Sousa Pereira; Washington Santos de Almeida; Sara de Almeida Alves Simões; Ana Caroline Akeme Yamamoto; Janaina Vasconcellos Ribeiro de Souza; Evelin Rodrigues Martins; Fábio Alexandre Leal dos Santos; Rosane Christine Hahn', 2018, '巴西马托格罗索州图书馆环境', '研究汇总了七座图书馆的环境真菌记录。按原表分类名称归档，不以环境检出推定健康风险或工业性能。'),
  (81331, '10.4236/aim.2017.712068', 'https://www.scirp.org/journal/paperinformation?paperid=81331', 'Characterization of Yeasts Capable of Neutralizing Acidic Media from Natural Neutral Environments', 'Shintaro Nagaoka; Takako Kobayashi; Yuko Kajiwara; Masahiko Okai; Masami Ishida; Naoto Urano', 2017, '日本自然环境样本', '作者对环境酵母进行鉴定。仅采用表中明确到种的鉴定记录，未将分离物的表型推广至物种。'),
  (49778, '10.4236/aim.2014.412088', 'https://www.scirp.org/journal/paperinformation?paperid=49778', 'The Evaluation of Bioremediation Potential of a Yeast Collection Isolated from Composting', 'Bianca Trama; João Daniel Santos Fernandes; Geórgia Labuto; Júlio Cézar Franco de Oliveira; Cristina Viana-Niero; Renata C. Pascon; Marcelo A. Vallim', 2014, '巴西圣保罗动物园堆肥', '补录堆肥中的酵母鉴定资料。分类记录不能证明具体的修复能力。'),
  (97275, '10.4236/aim.2019.912065', 'https://www.scirp.org/journal/paperinformation?paperid=97275', 'Bioethanol Production from Molasses by Yeasts with Stress-Tolerance Isolated from Aquatic Environments in Japan', 'Yuka Naito; Masahiko Okai; Masami Ishida; Masachika Takashio; Naoto Urano', 2019, '日本水环境样本', '研究对水环境来源酵母进行分类鉴定与发酵研究，按物种合并同名材料。'),
  (19665, '10.4236/aim.2012.22008', 'https://www.scirp.org/journal/paperinformation?paperid=19665', 'The Ability of Edible Mushrooms to Act as Biocatalysts: Preparation of Chiral Alcohols Using Basidiomycete Strains', 'Kohji Ishihara; Yukiko Nishikawa; Mari Kaneko; Anna Kinoshita; Nozomi Kumazawa; Daichi Kobashigawa; Kohei Kuroda; Masashi Osawa; Tatsunori Yamamoto; Nobuyoshi Nakajima; Hiroki Hamada; Noriyoshi Masuoka', 2012, '日本大型真菌研究材料', '作者比较多种担子菌材料。材料清单与后续催化试验的范围不同，仅收录确有记载的研究用途。'),
  (41290, '10.4236/aim.2013.38A007', 'https://www.scirp.org/journal/paperinformation?paperid=41290', 'Assessment of Factors Influencing Trace Element Content of the Basidiomycetes in the European Part of Russia', 'Anatoly Gorbunov; Sergey Lyapunov; Elizaveta Mochalova; Marina Frontasyeva; Sergey Pavlov', 2013, '俄罗斯欧洲部分的野外样本', '研究比较大型真菌的微量元素含量，材料限于论文所列样本。'),
  (41297, '10.4236/aim.2013.38A009', 'https://www.scirp.org/journal/paperinformation?paperid=41297', 'Diversity of Filamentous Fungi of Area from Brazilian Caatinga and High-Level Tannase Production Using Mango (Mangifera indica L.) and Surinam Cherry (Eugenia uniflora L.) Leaves under SSF', 'Roberta Cruz; Juliana Silva de Lima; Julyana Cordoville Fonseca; Maria José dos Santos Fernandes; Débora Maria Massa Lima; Gustavo Pereira Duda; Keila Aparecida Moreira; Cristina Maria de Souza Motta', 2013, '巴西伯南布哥州卡廷加土壤', '补录土壤真菌调查中的物种分布，不外推其酶学性能。'),
  (25845, '10.4236/aim.2012.24059', 'https://www.scirp.org/journal/paperinformation?paperid=25845', 'Changes in Microfungal Community in Cherrapunji—The Wettest Patch on Earth as Influenced by Heavy Rain and Soil Degradation', 'Purabi Saikia; Santa Ram Joshi', 2012, '印度乞拉朋齐土壤', '补录林地与退化地真菌调查中的分类记录。'),
  (73903, '10.4236/aim.2017.72010', 'https://www.scirp.org/journal/paperinformation?paperid=73903', 'Solid-State Cultivation of Edible Oyster Mushrooms, Pleurotus spp. under Laboratory Conditions', 'Anastasia A. Shnyreva; Elena Y. Kozhevnikova; Artem V. Barkov; Alla V. Shnyreva', 2017, '侧耳属菌株比较试验', '原文沿用侧耳属名称，另列 GBIF 名称用于检索。分类映射不代表重新鉴定了原材料。'),
  (118934, '10.4236/aim.2022.127031', 'https://www.scirp.org/journal/paperinformation?paperid=118934', 'In Vitro Screening of Endophytic Trichoderma sp. Isolated from Oil Palm in FGV Plantation against Ganoderma boninense', 'Elya Masya Mohd Fishal; Ili Bazilah Abd Razak; Nor Hidayah Bohari; Muhammad Ashraf Arif Mohd Nasir', 2022, '油棕内生真菌', '研究在油棕内生真菌中鉴定木霉。按论文分类结果记录，不外推田间效果。'),
  (68699, '10.4236/aim.2016.68056', 'https://www.scirp.org/journal/paperinformation?paperid=68699', 'Heavy Metal Profile of Oreochromis niloticus Harvested from E-Waste Polluted Vials and Associated Fungi', 'Adeyemi Isaac Sanusi', 2016, '含电子废弃物的土壤', '作者分别列出两组土样的真菌记录。观察不能证明污染物降解能力。'),
  (41918, '10.4236/aim.2014.41002', 'https://www.scirp.org/journal/paperinformation?paperid=41918', 'Cultivated Mushrooms in Malawi: A Look at the Present Situation', 'Alfred Chioza; Shoji Ohga', 2014, '马拉维菇类市场', '论文描述调查当时马拉维当地生产与进口菇类的来源。');

CREATE TEMP TABLE aim083_taxon (
  gbif integer PRIMARY KEY, accepted text UNIQUE NOT NULL, original text UNIQUE NOT NULL,
  phylum text NOT NULL, class_name text NOT NULL, order_name text,
  family text, allow_new boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO aim083_taxon VALUES
  (5243447, 'Agaricus bisporus', 'Agaricus bisporus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', false),
  (8404562, 'Alternaria alternariae', 'Ulocladium alternariae', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (8407362, 'Alternaria botrytis', 'Ulocladium botrytis', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616115, 'Alternaria chlamydospora', 'Alternaria chlamydospora', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616137, 'Alternaria citri', 'Alternaria citri', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616317, 'Alternaria geophila', 'Alternaria geophila', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616954, 'Alternaria infectoria', 'Alternaria infectoria', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2615876, 'Alternaria longissima', 'Alternaria longissima', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616214, 'Alternaria tenuissima', 'Alternaria tenuissima', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (5259902, 'Aspergillus aculeatus', 'Aspergillus aculeatus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (5260103, 'Aspergillus amstelodami', 'Aspergillus amstelodami', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259890, 'Aspergillus avenaceus', 'Aspergillus avenaceus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5260032, 'Aspergillus candidus', 'Aspergillus candidus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259925, 'Aspergillus carneus', 'Aspergillus carneus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5260101, 'Aspergillus chevalieri', 'Aspergillus chevalieri', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259953, 'Aspergillus conicus', 'Aspergillus conicus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259935, 'Aspergillus flavipes', 'Aspergillus flavipes', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5260028, 'Aspergillus flavofurcatus', 'Aspergillus flavofurcatus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259848, 'Aspergillus giganteus', 'Aspergillus giganteus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (8629532, 'Aspergillus glaucus', 'Aspergillus glaucus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259787, 'Aspergillus japonicus', 'Aspergillus japonicus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259905, 'Aspergillus melleus', 'Aspergillus melleus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5488902, 'Aspergillus ornatulus', 'Aspergillus ornatulus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259984, 'Aspergillus penicillioides', 'Aspergillus penicillioides', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259907, 'Aspergillus repens', 'Aspergillus reptans', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259965, 'Aspergillus ruber', 'Aspergillus rubrum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259970, 'Aspergillus sclerotiorum', 'Aspergillus sclerotiorum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259880, 'Aspergillus sojae', 'Aspergillus sojae', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259852, 'Aspergillus sulphureus', 'Aspergillus sulphureus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Trichocomaceae', true),
  (5260043, 'Aspergillus tamarii', 'Aspergillus tamarii', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (5259981, 'Aspergillus unguis', 'Aspergillus unguis', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5259912, 'Aspergillus violaceofuscus', 'Aspergillus violaceofuscus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (8184772, 'Aureobasidium melanogenum', 'Aureobasidium melanogenum', 'Ascomycota', 'Dothideomycetes', 'Dothideales', 'Saccotheciaceae', true),
  (7788881, 'Bettsia fastidia', 'Chrysosporium fastidium', 'Ascomycota', 'Eurotiomycetes', 'Ascosphaerales', 'Ascosphaeraceae', true),
  (9652462, 'Buckleyzyma aurantiaca', 'Rhodotorula aurantiaca', 'Basidiomycota', 'Cystobasidiomycetes', 'Buckleyzymales', 'Buckleyzymaceae', true),
  (2518293, 'Bullera alba', 'Bullera alba', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Bulleraceae', true),
  (3480019, 'Candida ethanolica', 'Candida ethanolica', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Debaryomycetaceae', true),
  (2573741, 'Chaetomium globosum', 'Chaetomium globosum', 'Ascomycota', 'Sordariomycetes', 'Sordariales', 'Chaetomiaceae', true),
  (5250654, 'Circinella muscae', 'Circinella muscae', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Syncephalastraceae', true),
  (2620645, 'Cladosporium colocasiae', 'Cladosporium colocasiae', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (3502008, 'Cladosporium delicatulum', 'Cladosporium delicatulum', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (2620585, 'Cladosporium herbarum', 'Cladosporium herbarum', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (2620615, 'Cladosporium macrocarpum', 'Cladosporium macrocarpum', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (2620632, 'Cladosporium sphaerospermum', 'Cladosporium sphaerospermum', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (2620623, 'Cladosporium tenuissimum', 'Cladosporium tenuissimum', 'Ascomycota', 'Dothideomycetes', 'Capnodiales', 'Cladosporiaceae', true),
  (10604897, 'Cordyceps farinosa', 'Paecilomyces farinosus', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Cordycipitaceae', true),
  (8216905, 'Curvularia australiensis', 'Bipolaris australiensis', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616467, 'Curvularia brachyspora', 'Curvularia brachyspora', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616422, 'Curvularia clavata', 'Curvularia clavata', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (8240153, 'Curvularia hawaiiensis', 'Bipolaris hawaiiensis', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2616016, 'Curvularia lunata', 'Curvularia lunata', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2615960, 'Curvularia spicifera', 'Bipolaris spicifera', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (7535089, 'Cystobasidium minutum', 'Rhodotorula minuta', 'Basidiomycota', 'Cystobasidiomycetes', 'Cystobasidiales', 'Cystobasidiaceae', true),
  (9785711, 'Diutina catenulata', 'Candida catenulata', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', NULL, true),
  (9805785, 'Diutina rugosa', 'Candida rugosa', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', NULL, true),
  (12221741, 'Emericella versicolor', 'Aspergillus versicolor', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2617206, 'Epicoccum nigrum', 'Epicoccum nigrum', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Didymellaceae', true),
  (9782081, 'Filobasidium magnum', 'Filobasidium magnum', 'Basidiomycota', 'Tremellomycetes', 'Filobasidiales', 'Filobasidiaceae', true),
  (2577812, 'Geniculospora inflata', 'Articulospora inflata', 'Ascomycota', 'Leotiomycetes', 'Helotiales', 'Tricladiaceae', true),
  (2540800, 'Grifola frondosa', 'Grifola frondosa', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Grifolaceae', false),
  (7992799, 'Hannaella pagnoccae', 'Hannaella pagnoccae', 'Basidiomycota', 'Tremellomycetes', 'Tremellales', 'Bulleribasidiaceae', true),
  (3480779, 'Hanseniaspora guilliermondii', 'Hanseniaspora guilliermondii', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycodaceae', true),
  (9113338, 'Hypsizygus ulmarius', 'Lyophyllum ulmarium', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Lyophyllaceae', true),
  (7523992, 'Ilyonectria destructans', 'Cylindrocarpon destructans', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', true),
  (10266842, 'Kazachstania humilis', 'Candida humilis', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (11954699, 'Keithomyces carneus', 'Paecilomyces carneus', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Clavicipitaceae', true),
  (2599161, 'Lachancea kluyveri', 'Lachancea kluyveri', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (7925734, 'Lactarius deterrimus', 'Lactarius deterrimus', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', true),
  (2537743, 'Lentinula edodes', 'Lentinula edodes', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Omphalotaceae', false),
  (9031899, 'Lentinus sajor-caju', 'Pleurotus sajor-caju', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', true),
  (5242097, 'Lepista sordida', 'Lepista sordida', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Tricholomataceae', true),
  (3384411, 'Leucosporidium golubevii', 'Leucosporidium golubevii', 'Basidiomycota', 'Microbotryomycetes', 'Leucosporidiales', 'Leucosporidiaceae', true),
  (12197618, 'Limtongozyma cylindracea', 'Candida cylindracea', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', NULL, true),
  (2531680, 'Macrocybe gigantea', 'Tricholoma giganteum', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Callistosporiaceae', true),
  (7418504, 'Mariannaea elegans', 'Mariannaea elegans', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Nectriaceae', true),
  (5893383, 'Meyerozyma guilliermondii', 'Meyerozyma guilliermondii', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Debaryomycetaceae', true),
  (7816159, 'Microbotryozyma collariae', 'Microbotryozyma collariae', 'Basidiomycota', 'Microbotryomycetes', 'Microbotryales', 'Ustilentylomataceae', true),
  (9766303, 'Moesziomyces antarcticus', 'Pseudozyma antarctica', 'Basidiomycota', 'Ustilaginomycetes', 'Ustilaginales', 'Ustilaginaceae', true),
  (5259746, 'Monascus ruber', 'Monascus ruber', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Monascaceae', true),
  (5250488, 'Mucor mucedo', 'Mucor mucedo', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Mucoraceae', true),
  (5253985, 'Neurospora sitophila', 'Chrysonilia sitophila', 'Ascomycota', 'Sordariomycetes', 'Sordariales', 'Sordariaceae', true),
  (2569650, 'Nigrospora oryzae', 'Nigrospora sphaerica', 'Ascomycota', 'Sordariomycetes', 'Trichosphaeriales', 'Trichosphaeriaceae', true),
  (2615498, 'Ochrocladosporium elatum', 'Cladosporium elatum', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Coniothyriaceae', true),
  (2598166, 'Paecilomyces penicillatus', 'Paecilomyces penicillatus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597594, 'Penicillium citreonigrum', 'Penicillium citreonigrum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (2597681, 'Penicillium citrinum', 'Penicillium citrinum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597689, 'Penicillium corylophilum', 'Penicillium corylophilum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597849, 'Penicillium glabrum', 'Penicillium glabrum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (2597977, 'Penicillium implicatum', 'Penicillium implicatum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (2597864, 'Penicillium italicum', 'Penicillium italicum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597648, 'Penicillium restrictum', 'Penicillium restrictum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (2597858, 'Penicillium sclerotiorum', 'Penicillium sclerotiorum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (2597887, 'Penicillium spinulosum', 'Penicillium spinulosum', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', false),
  (2574871, 'Pestalotiopsis funerea', 'Pestalotiopsis funerea', 'Ascomycota', 'Sordariomycetes', 'Amphisphaeriales', 'Pestalotiopsidaceae', true),
  (2574966, 'Pestalotiopsis microspora', 'Pestalotiopsis microspora', 'Ascomycota', 'Sordariomycetes', 'Amphisphaeriales', 'Pestalotiopsidaceae', true),
  (3479625, 'Pichia barkeri', 'Pichia barkeri', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (2599398, 'Pichia fermentans', 'Pichia fermentans', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (3479462, 'Pichia occidentalis', 'Candida sorbosa', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Saccharomycetaceae', true),
  (2526530, 'Pleurotus ostreatus', 'Pleurotus ostreatus', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', false),
  (3386532, 'Rhizopus arrhizus', 'Rhizopus chlamydosporus', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Rhizopodaceae', true),
  (2556456, 'Sporobolomyces roseus', 'Sporobolomyces roseus', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales', 'Sporidiobolaceae', true),
  (3383956, 'Sporobolomyces salmonicolor', 'Sporobolomyces salmonicolor', 'Basidiomycota', 'Microbotryomycetes', 'Sporidiobolales', 'Sporidiobolaceae', true),
  (7485478, 'Stemphylium botryosum', 'Stemphylium botryosum', 'Ascomycota', 'Dothideomycetes', 'Pleosporales', 'Pleosporaceae', true),
  (2612876, 'Sydowia polyspora', 'Hormonema dematioides', 'Ascomycota', 'Dothideomycetes', 'Dothideales', 'Dothioraceae', true),
  (9659558, 'Symmetrospora coprosmae', 'Hannaella coprosmae', 'Basidiomycota', 'Cystobasidiomycetes', NULL, 'Symmetrosporaceae', true),
  (2558362, 'Syncephalastrum racemosum', 'Syncephalastrum racemosum', 'Mucoromycota', 'Mucoromycetes', 'Mucorales', 'Syncephalastraceae', true),
  (7642580, 'Talaromyces rugulosus', 'Talaromyces rugulosus', 'Ascomycota', 'Eurotiomycetes', 'Eurotiales', 'Aspergillaceae', true),
  (5251325, 'Trichoderma asperellum', 'Trichoderma asperellum', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Hypocreaceae', true),
  (5251352, 'Trichoderma harzianum', 'Trichoderma harzianum', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Hypocreaceae', false),
  (5241820, 'Tricholoma matsutake', 'Tricholoma matsutake', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Tricholomataceae', true),
  (2561979, 'Trichothecium roseum', 'Trichoderma roseum', 'Ascomycota', 'Sordariomycetes', 'Hypocreales', 'Myrotheciomycetaceae', true),
  (2591099, 'Tritirachium oryzae', 'Tritirachium oryzae', 'Basidiomycota', 'Tritirachiomycetes', 'Tritirachiales', 'Tritirachiaceae', true),
  (3480803, 'Wickerhamomyces anomalus', 'Wickerhamomyces anomalus', 'Ascomycota', 'Saccharomycetes', 'Saccharomycetales', 'Wickerhamomycetaceae', false);

CREATE TEMP TABLE aim083_observation (
  paper_id integer REFERENCES aim083_paper, gbif integer REFERENCES aim083_taxon,
  locator text NOT NULL, finding text NOT NULL, PRIMARY KEY (paper_id, gbif)
) ON COMMIT DROP;

INSERT INTO aim083_observation VALUES
  (19665, 2531680, '表 1，第 68 页', 'Tricholoma giganteum 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 2537743, '表 1，第 68 页', 'Lentinula edodes 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 2540800, '表 1，第 68 页', 'Grifola frondosa 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 5241820, '表 1，第 68 页', 'Tricholoma matsutake 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 5242097, '表 1，第 68 页', 'Lepista sordida 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 5243447, '表 1，第 68 页', 'Agaricus bisporus 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (19665, 9113338, '表 1，第 68 页', 'Lyophyllum ulmarium 被列为大型真菌生物催化研究的前期比较材料。该表不能单独证明催化活性。'),
  (25845, 2558362, '表 2，第 461 页', '乞拉朋齐土壤群落调查列出了 Syncephalastrum racemosum 的季节分布记录。'),
  (25845, 2616016, '表 2，第 462 页', '乞拉朋齐土壤群落调查列出了 Curvularia lunata 的季节分布记录。'),
  (41290, 7925734, '表 2，第 40 页', '作者列出了 Lactarius deterrimus 的微量元素测量结果，表中样本量为 5。'),
  (41297, 5259852, '表 1，第 55 页', '巴西卡廷加土壤真菌名录在旱季样本中记录到 Aspergillus sulphureus。'),
  (41297, 5259890, '表 1，第 55 页', '巴西卡廷加土壤真菌名录在旱季样本中记录到 Aspergillus avenaceus。'),
  (41297, 5259925, '表 1，第 55 页', '巴西卡廷加土壤真菌名录在旱季样本中记录到 Aspergillus carneus。'),
  (41297, 5260028, '表 1，第 55 页', '巴西卡廷加土壤真菌名录在旱季样本中记录到 Aspergillus flavofurcatus。'),
  (41297, 5260032, '表 1，第 55 页', '巴西卡廷加土壤真菌名录在旱季样本中记录到 Aspergillus candidus。'),
  (41918, 2526530, '摘要，第 6 页', '论文记录马拉维当地种植者向超市供应糙皮侧耳。记录限于调查时期。'),
  (41918, 5243447, '摘要，第 6 页', '论文记录马拉维部分超市销售南非进口的双孢蘑菇。记录限于调查时期。'),
  (49778, 2599398, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Pichia fermentans。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 3479462, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Candida sorbosa。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 3479625, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Pichia barkeri。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 3480019, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Candida ethanolica。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 3480779, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Hanseniaspora guilliermondii。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 9785711, '表 2，第 801 页', '圣保罗动物园堆肥酵母名录中出现 Candida catenulata。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 9805785, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Candida rugosa。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (49778, 10266842, '表 2，第 802 页', '圣保罗动物园堆肥酵母名录中出现 Candida humilis。论文未据分类结果证明该物种具有普遍的修复能力。'),
  (68699, 2577812, '表 2，第 559 页', '原文将 Articulospora inflata 列于含电子废弃物的土壤组，不能据此判断其修复作用。'),
  (73903, 9031899, '表 1，第 127 页', '论文以 Pleurotus sajor-caju 列出两份商业来源材料，名称仅按原文与分类数据库对照。'),
  (81331, 2518293, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Bullera alba，该分类结果不代表整个物种的功能。'),
  (81331, 3384411, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Leucosporidium golubevii，该分类结果不代表整个物种的功能。'),
  (81331, 5893383, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Meyerozyma guilliermondii，该分类结果不代表整个物种的功能。'),
  (81331, 7816159, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Microbotryozyma collariae，该分类结果不代表整个物种的功能。'),
  (81331, 7992799, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Hannaella pagnoccae，该分类结果不代表整个物种的功能。'),
  (81331, 9659558, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Hannaella coprosmae，该分类结果不代表整个物种的功能。'),
  (81331, 9766303, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Pseudozyma antarctica，该分类结果不代表整个物种的功能。'),
  (81331, 9782081, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Filobasidium magnum，该分类结果不代表整个物种的功能。'),
  (81331, 12197618, '表 2，第 892 页', '作者将自然环境样本中的部分酵母鉴定为 Candida cylindracea，该分类结果不代表整个物种的功能。'),
  (84342, 2556456, '表 1 第 115 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Sporobolomyces roseus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2561979, '表 1 第 142 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Trichoderma roseum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2569650, '表 1 第 168 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Nigrospora sphaerica。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2573741, '表 1 第 60 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Chaetomium globosum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2574871, '表 1 第 118 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Pestalotiopsis funerea。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2574966, '表 1 第 119 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Pestalotiopsis microspora。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2591099, '表 1 第 62 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Tritirachium oryzae。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597594, '表 1 第 45 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium citreonigrum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597648, '表 1 第 54 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium restrictum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597681, '表 1 第 46 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium citrinum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597689, '表 1 第 47 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium corylophilum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597849, '表 1 第 50 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium glabrum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597858, '表 1 第 55 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium sclerotiorum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597864, '表 1 第 52 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium italicum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597887, '表 1 第 57 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium spinulosum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2597977, '表 1 第 51 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Penicillium implicatum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2598166, '表 1 第 127 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Paecilomyces penicillatus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2612876, '表 1 第 73 项，第 331 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Hormonema dematioides。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2615498, '表 1 第 66 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium elatum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2615876, '表 1 第 139 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria longissima。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2615960, '表 1 第 152 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Bipolaris spicifera。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616016, '表 1 第 163 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Curvularia lunata。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616115, '表 1 第 135 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria chlamydospora。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616137, '表 1 第 136 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria citri。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616214, '表 1 第 140 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria tenuissima。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616317, '表 1 第 137 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria geophila。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616422, '表 1 第 161 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Curvularia clavata。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616467, '表 1 第 160 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Curvularia brachyspora。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2616954, '表 1 第 138 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Alternaria infectoria。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2617206, '表 1 第 153、154 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Epicoccum nigrum。原表另列 Epicoccum purpurascens，按同一分类键合并。'),
  (84342, 2620585, '表 1 第 67 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium herbarum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2620615, '表 1 第 68 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium macrocarpum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2620623, '表 1 第 70 项，第 331 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium tenuissimum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2620632, '表 1 第 69 项，第 331 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium sphaerospermum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 2620645, '表 1 第 64 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium colocasiae。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 3383956, '表 1 第 116 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Sporobolomyces salmonicolor。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 3386532, '表 1 第 176 项，第 334 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Rhizopus chlamydosporus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 3502008, '表 1 第 65 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cladosporium delicatulum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5250488, '表 1 第 174 项，第 334 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Mucor mucedo。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5250654, '表 1 第 171 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Circinella muscae。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5253985, '表 1 第 166 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Chrysonilia sitophila。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259746, '表 1 第 43 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Monascus ruber。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259787, '表 1 第 18 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus japonicus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259848, '表 1 第 16 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus giganteus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259852, '表 1 第 35 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus sulphureus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259880, '表 1 第 34 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus sojae。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259902, '表 1 第 1 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus aculeatus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259905, '表 1 第 19 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus melleus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259907, '表 1 第 30 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus reptans。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259912, '表 1 第 42 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus violaceofuscus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259925, '表 1 第 6 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus carneus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259935, '表 1 第 12 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus flavipes。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259953, '表 1 第 10 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus conicus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259965, '表 1 第 31 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus rubrum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259970, '表 1 第 33 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus sclerotiorum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259981, '表 1 第 39 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus unguis。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5259984, '表 1 第 28 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus penicillioides。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5260032, '表 1 第 4 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus candidus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5260043, '表 1 第 37 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus tamarii。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5260101, '表 1 第 7 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus chevalieri。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5260103, '表 1 第 2 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus amstelodami。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 5488902, '表 1 第 25 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus ornatulus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7418504, '表 1 第 61 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Mariannaea elegans。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7485478, '表 1 第 158 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Stemphylium botryosum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7523992, '表 1 第 146 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Cylindrocarpon destructans。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7535089, '表 1 第 113 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Rhodotorula minuta。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7642580, '表 1 第 108 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Talaromyces rugulosus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 7788881, '表 1 第 147 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Chrysosporium fastidium。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8184772, '表 1 第 71 项，第 331 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aureobasidium melanogenum。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8216905, '表 1 第 150 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Bipolaris australiensis。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8240153, '表 1 第 151 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Bipolaris hawaiiensis。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8404562, '表 1 第 156 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Ulocladium alternariae。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8407362, '表 1 第 157 项，第 333 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Ulocladium botrytis。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 8629532, '表 1 第 17 项，第 329 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus glaucus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 9652462, '表 1 第 111 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Rhodotorula aurantiaca。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 10604897, '表 1 第 124 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Paecilomyces farinosus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 11954699, '表 1 第 123 项，第 332 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Paecilomyces carneus。该记录仅支持本次调查范围内的出现信息。'),
  (84342, 12221741, '表 1 第 41 项，第 330 页', '巴西马托格罗索州七座图书馆的联合调查在环境样本名录中列出 Aspergillus versicolor。该记录仅支持本次调查范围内的出现信息。'),
  (97275, 2599161, '表 2，第 1006 页', '论文在不同采样站的水环境酵母中均记录到 Lachancea kluyveri，同名材料合并为一条物种记录。'),
  (97275, 3480803, '表 2，第 1006 页', '论文在不同采样站的水环境酵母中均记录到 Wickerhamomyces anomalus，同名材料合并为一条物种记录。'),
  (118934, 5251325, '表 5，第 451 页', '论文在油棕内生真菌的分类研究中报告了 Trichoderma asperellum，物种名仅用于追溯研究对象。'),
  (118934, 5251352, '表 5，第 451 页', '论文在油棕内生真菌的分类研究中报告了 Trichoderma harzianum，物种名仅用于追溯研究对象。');

-- Resolve all candidates before writing. A name collision, strain-specific match,
-- or competing GBIF mapping must never silently retarget a paper.
CREATE TEMP TABLE aim083_target ON COMMIT DROP AS
WITH candidates AS (
  SELECT t.*, replace(lower(t.accepted),' ','-') AS slug,
         'GBIF:' || t.gbif AS taxonomy_source
  FROM aim083_taxon t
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
FROM aim083_target t
WHERE t.is_new AND NOT EXISTS (SELECT 1 FROM taxonomies x WHERE x.source=t.taxonomy_source);

INSERT INTO species (id,slug,latin_name,organism_type,taxonomy_id,source_environment,summary,status)
SELECT DISTINCT ON (t.gbif) t.species_id,t.slug,t.accepted,'fungi',x.id,p.environment,o.finding,'draft'
FROM aim083_target t
JOIN taxonomies x ON x.source=t.taxonomy_source
JOIN aim083_observation o USING (gbif)
JOIN aim083_paper p USING (paper_id)
WHERE t.is_new
ORDER BY t.gbif,p.paper_id,x.id;

INSERT INTO species_aliases (species_id,alias_name,alias_type,source)
SELECT species_id,original,'synonym',taxonomy_source
FROM aim083_target WHERE is_new AND accepted<>original;

-- Canonicalize DOI case, whitespace and the usual resolver prefixes.
CREATE TEMP TABLE aim083_doi ON COMMIT DROP AS
SELECT id, regexp_replace(lower(btrim(doi)), '^(https?://(dx[.])?doi[.]org/|doi:[[:space:]]*)', '') AS normalized
FROM literatures WHERE nullif(btrim(doi),'') IS NOT NULL;

WITH added AS (
  INSERT INTO literatures (title,authors,journal,publication_year,doi,source_url,abstract,source_type)
  SELECT p.title,p.authors,'Advances in Microbiology',p.pub_year,p.doi,p.url,p.summary,'paper'
  FROM aim083_paper p
  WHERE NOT EXISTS (SELECT 1 FROM aim083_doi d WHERE d.normalized=lower(p.doi))
    AND EXISTS (SELECT 1 FROM aim083_observation o JOIN aim083_target t USING(gbif)
                WHERE o.paper_id=p.paper_id)
  RETURNING id,doi
)
INSERT INTO aim083_doi SELECT id,lower(doi) FROM added;

-- Never republish previously reviewed content. Published entries get only
-- a private source record, since every evidence on a published species is public.
WITH pending AS (
  SELECT t.species_id,t.gbif,t.original,p.doi,p.url,o.locator,o.finding,
         ref.id AS literature_id
  FROM aim083_target t
  JOIN species s ON s.id=t.species_id
  JOIN aim083_observation o USING (gbif)
  JOIN aim083_paper p USING (paper_id)
  JOIN LATERAL (
    SELECT id FROM aim083_doi WHERE normalized=lower(p.doi) ORDER BY id LIMIT 1
  ) ref ON true
  WHERE NOT EXISTS (
    SELECT 1 FROM evidences e JOIN aim083_doi d ON d.id=e.literature_id
    WHERE e.species_id=t.species_id AND d.normalized=lower(p.doi)
      -- Rehydrate source metadata for drafts already imported on schema 019.
      AND e.conclusion <> o.finding || '（' || o.locator || '）'
  )
), added AS (
  INSERT INTO species_source_records
    (species_id,source_name,external_id,source_url,original_scientific_name,localized_summary,raw_payload,retrieved_at)
  SELECT species_id,'SCIRP AIM',lower(doi)||'#'||gbif,url,original,finding,
         jsonb_build_object('batch','aim-002','doi',doi,'gbif_species_key',gbif,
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
    SELECT 1 FROM evidences e JOIN aim083_doi d ON d.id=e.literature_id
    WHERE e.species_id=a.species_id AND d.normalized=lower(a.raw_payload->>'doi')
  );
