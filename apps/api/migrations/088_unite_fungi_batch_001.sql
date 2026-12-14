-- UNITE Community, Abarenkov K (2024), PlutoF via GBIF, doi:10.15468/mkpcy3.
-- CC BY 4.0 https://creativecommons.org/licenses/by/4.0/
-- Named species subset and grouped SH identifiers. See docs/unite/001/README.md.
CREATE TEMP TABLE unite001 (
  taxon text PRIMARY KEY, usage_key integer UNIQUE NOT NULL, gbif integer UNIQUE NOT NULL,
  latin text UNIQUE NOT NULL, scientific text NOT NULL, phylum text NOT NULL,
  class_name text NOT NULL, order_name text NOT NULL, family text NOT NULL,
  sh text[] NOT NULL CHECK (cardinality(sh)>0), allow_new boolean NOT NULL
) ON COMMIT DROP;

INSERT INTO unite001 VALUES
  ('182783', 142400087, 5455910, 'Agaricus abruptibulbus', 'Agaricus abruptibulbus Peck', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH1082147.10FU}', true),
  ('131165', 203700045, 7505932, 'Agaricus agrinferus', 'Agaricus agrinferus Kerrigan & Callac', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH1489855.10FU}', true),
  ('1617451', 308030105, 5456776, 'Agaricus alachuanus', 'Agaricus alachuanus Murrill', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0757478.10FU}', true),
  ('1188372', 333082448, 12206753, 'Agaricus albiceps', 'Agaricus albiceps R.L. Zhao & B. Cao', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH1082325.10FU}', true),
  ('673430', 142399771, 9787617, 'Agaricus albosquamosus', 'Agaricus albosquamosus L.J. Chen, K.D. Hyde & R.L. Zhao', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0019001.10FU}', true),
  ('728257', 142399776, 5454892, 'Agaricus amicosus', 'Agaricus amicosus Kerrigan', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0757142.10FU}', true),
  ('761329', 194377774, 9988380, 'Agaricus angusticystidiatus', 'Agaricus angusticystidiatus M.Q. He, Desjardin, K.D. Hyde & R.L. Zhao', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0019022.10FU}', true),
  ('1193348', 203700624, 11445585, 'Auricularia africana', 'Auricularia africana Y.C. Dai & F. Wu', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0018306.10FU}', true),
  ('134438', 142369775, 5249296, 'Auricularia americana', 'Auricularia americana Parmasto & I. Parmasto ex Audet, Boulet & Sirard', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0756425.10FU,SH1081141.10FU,SH1081171.10FU,SH1081173.10FU,SH1081207.10FU}', true),
  ('244245', 142369801, 9711512, 'Auricularia angiospermarum', 'Auricularia angiospermarum Y.C. Dai, F. Wu & D.W. Li', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0756353.10FU}', true),
  ('1178870', 194378010, 9698317, 'Auricularia asiatica', 'Auricularia asiatica Bandara & K.D. Hyde', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0018308.10FU}', true),
  ('134439', 142369902, 5249271, 'Auricularia auricula-judae', 'Auricularia auricula-judae (Bull.) Quel.', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0018329.10FU,SH0103682.10FU,SH0211243.10FU,SH0756431.10FU,SH1081159.10FU,SH1081166.10FU,SH1081241.10FU}', true),
  ('1188571', 201866959, 11558063, 'Auricularia australiana', 'Auricularia australiana Y.C. Dai & F. Wu', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0756409.10FU}', true),
  ('244244', 142369835, 9810721, 'Auricularia brasiliana', 'Auricularia brasiliana Y.C. Dai & F. Wu', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0018300.10FU}', true),
  ('135281', 142376819, 8733688, 'Boletus aereus', 'Boletus aereus Bull.', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0211242.10FU,SH1828938.10FU}', true),
  ('211615', 142376720, 7657221, 'Boletus albobrunnescens', 'Boletus albobrunnescens Desjardin, Dentinger & Arora', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0142856.10FU}', true),
  ('1179988', 227689722, 6015920, 'Boletus atkinsonii', 'Boletus atkinsonii Peck', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0954865.10FU}', true),
  ('211617', 142376762, 7240413, 'Boletus auripes', 'Boletus auripes Peck', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0075642.10FU}', true),
  ('242987', 142377076, 7446714, 'Boletus austroedulis', 'Boletus austroedulis Halling & N.A. Fechner', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0080910.10FU}', true),
  ('135285', 194378600, 7977913, 'Boletus bainiugan', 'Boletus bainiugan Dentinger', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0151105.10FU}', true),
  ('1180859', 194378577, 6015668, 'Boletus billieae', 'Boletus billieae Both, Bessette & W.J. Neill', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0762897.10FU}', true),
  ('211751', 142371998, 8144057, 'Cantharellus albidolutescens', 'Cantharellus albidolutescens Buyck, G. Eyssartier & V. Hofst.', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0081037.10FU}', true),
  ('137196', 194373172, 7986474, 'Cantharellus altipes', 'Cantharellus altipes Buyck & V. Hofst.', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0135656.10FU}', true),
  ('211752', 142372141, 7871172, 'Cantharellus ambohitantelyensis', 'Cantharellus ambohitantelyensis Buyck & V. Hofst.', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0208267.10FU}', true),
  ('137197', 142372101, 5249555, 'Cantharellus amethysteus', 'Cantharellus amethysteus (Quél.) Sacc.', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0006171.10FU,SH0135661.10FU,SH1278998.10FU}', true),
  ('1187397', 201798047, 11450830, 'Cantharellus anzutake', 'Cantharellus anzutake W. Ogawa, N. Endo, M. Fukuda & A. Yamada', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0190026.10FU}', true),
  ('137198', 142372051, 5467036, 'Cantharellus appalachiensis', 'Cantharellus appalachiensis R.H. Petersen', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0091807.10FU}', true),
  ('1192321', 227464913, 12191200, 'Cantharellus austrosinensis', 'Cantharellus austrosinensis Ming Zhang, C.Q. Wang & T.H. Li', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0135627.10FU}', true),
  ('1181598', 194375520, 10882073, 'Hericium bembedjaense', 'Hericium bembedjaense Jumbam & Aime', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054323.10FU}', true),
  ('150771', 142380555, 5248548, 'Hericium cirrhatum', 'Hericium cirrhatum (Pers.) Nikol.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054318.10FU,SH0054319.10FU}', true),
  ('150773', 142380558, 5248532, 'Hericium coralloides', 'Hericium coralloides (Scop.) Pers.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054327.10FU,SH0205981.10FU,SH0816528.10FU,SH0816531.10FU,SH0816535.10FU}', true),
  ('756141', 168982714, 10755430, 'Hericium novae-zealandiae', 'Hericium novae-zealandiae (Colenso) Chr.A. Smith & J.A. Cooper', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054325.10FU}', true),
  ('243253', 142380566, 8116776, 'Hericium rajchenbergii', 'Hericium rajchenbergii Robledo & Hallenb.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0816537.10FU}', true),
  ('747781', 168982715, 8304632, 'Hericium yumthangense', 'Hericium yumthangense K. Das, Stalpers & Stielow', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054321.10FU}', true),
  ('667669', 205585923, 7760558, 'Laccaria acanthospora', 'Laccaria acanthospora A.W. Wilson & G.M. Muell.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0976086.10FU}', true),
  ('153769', 142385187, 2530977, 'Laccaria alba', 'Laccaria alba Zhu L. Yang & Lan Wang', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH1352051.10FU,SH1352226.10FU}', true),
  ('231479', 142385289, 3351455, 'Laccaria amethysteo-occidentalis', 'Laccaria amethysteo-occidentalis G.M. Muell.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0164677.10FU}', true),
  ('1180059', 201831885, 10890555, 'Laccaria araneosa', 'Laccaria araneosa H.J. Cho & Y.W. Lim', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH1351959.10FU}', true),
  ('231920', 142385419, 8000384, 'Laccaria aurantia', 'Laccaria aurantia Popa, Rexer, Donges, Zhu L. Yang & G. Kost', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0976055.10FU}', true),
  ('153773', 142385454, 2530973, 'Laccaria bicolor', 'Laccaria bicolor (Maire) P.D. Orton', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0976123.10FU,SH1352204.10FU}', true),
  ('153774', 142385237, 8593056, 'Laccaria canaliculata', 'Laccaria canaliculata (Sacc.) Massee', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0976022.10FU,SH1351977.10FU,SH1352000.10FU}', true),
  ('746309', 168983915, 9658040, 'Lactarius abieticola', 'Lactarius abieticola X.H. Wang', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH1333076.10FU}', true),
  ('751386', 168983885, 10708699, 'Lactarius acatlanensis', 'Lactarius acatlanensis Bandala, Montoya & A. Ramos', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0154918.10FU,SH0155032.10FU}', true),
  ('154021', 142384468, 5248768, 'Lactarius acerrimus', 'Lactarius acerrimus Britzelm.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0960924.10FU}', true),
  ('154023', 227488877, 5248814, 'Lactarius acutus', 'Lactarius acutus R. Heim', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0195722.10FU}', true),
  ('154026', 142384644, 5463060, 'Lactarius afroscrobiculatus', 'Lactarius afroscrobiculatus Verbeken & Van Rooij', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0212670.10FU}', true),
  ('756220', 168983862, 10885911, 'Lactarius albidigalus', 'Lactarius albidigalus X.H. Wang', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0960841.10FU}', true),
  ('1186229', 201821966, 11877379, 'Lactarius albidoarmeniacus', 'Lactarius albidoarmeniacus H. Lee, Wisitr. & Y.W. Lim', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0155070.10FU}', true),
  ('154871', 142377880, 7869532, 'Leccinum albostipitatum', 'Leccinum albostipitatum den Bakker & Noordel.', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0100765.10FU,SH0105506.10FU,SH0949906.10FU}', true),
  ('154880', 142377874, 2524560, 'Leccinum cyaneobasileucum', 'Leccinum cyaneobasileucum Lannoy & Estadès', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0100767.10FU}', true),
  ('154881', 142377886, 8562027, 'Leccinum duriusculum', 'Leccinum duriusculum (Schulzer) Singer', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0100239.10FU,SH0181225.10FU,SH0181226.10FU,SH0181227.10FU}', true),
  ('185237', 142377892, 2524503, 'Leccinum holopus', 'Leccinum holopus (Rostk.) Watling', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0100769.10FU}', true),
  ('154886', 227688853, 6015230, 'Leccinum insigne', 'Leccinum insigne A.H. Sm., Thiers & Watling', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0147529.10FU,SH0882461.10FU}', true),
  ('154887', 227688865, 7240451, 'Leccinum manzanitae', 'Leccinum manzanitae Thiers', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0882456.10FU}', true),
  ('1191545', 227688637, 12192739, 'Leccinum parascabrum', 'Leccinum parascabrum X. Meng & Yan C. Li & Zhu L. Yang', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0021666.10FU}', true),
  ('210542', 142434844, 7904574, 'Morchella americana', 'Morchella americana Clowez & Matherly', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0176752.10FU}', true),
  ('213124', 142434829, 7530725, 'Morchella anatolica', 'Morchella anatolica Işıloğlu, Spooner, Allı & Solak', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0167605.10FU}', true),
  ('158909', 142434811, 2594624, 'Morchella angusticeps', 'Morchella angusticeps Peck', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0852377.10FU,SH0852382.10FU,SH1201366.10FU}', true),
  ('673238', 168972531, 9661310, 'Morchella arbutiphila', 'Morchella arbutiphila Loizides, Bellanger & P.-A. Moreau', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0852390.10FU}', true),
  ('213125', 142434936, 7658119, 'Morchella castaneae', 'Morchella castaneae L. Romero & Clowez', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0176754.10FU}', true),
  ('158914', 142434877, 2594612, 'Morchella crassipes', 'Morchella crassipes (Vent.) Pers.', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0077199.10FU,SH0077201.10FU,SH0077202.10FU,SH0995275.10FU,SH0995282.10FU,SH0995291.10FU,SH0995295.10FU}', true),
  ('158917', 142434913, 7597561, 'Morchella diminutiva', 'Morchella diminutiva M. Kuo, Dewsbury, Moncalvo & S.L. Stephenson', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0028482.10FU}', true),
  ('673273', 142434802, 9662116, 'Morchella disparilis', 'Morchella disparilis Loizides & P.-A. Moreau', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Morchellaceae', '{SH0078597.10FU}', true),
  ('165162', 142411066, 2534102, 'Pholiota aurivella', 'Pholiota aurivella (Batsch) P. Kumm.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0759012.10FU,SH1084393.10FU}', true),
  ('1181389', 194375099, 3343912, 'Pholiota avellaneifolia', 'Pholiota avellaneifolia A.H. Sm. & Hesler', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0995125.10FU}', true),
  ('1179604', 194375109, 3343946, 'Pholiota baeosperma', 'Pholiota baeosperma Singer', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0105420.10FU}', true),
  ('165164', 142411097, 2534223, 'Pholiota brunnescens', 'Pholiota brunnescens A.H. Sm. & Hesler', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0943699.10FU}', true),
  ('165167', 151693109, 3343764, 'Pholiota castanea', 'Pholiota castanea A.H. Sm. & Hesler', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH1810505.10FU}', true),
  ('167870', 142412166, 2526471, 'Pleurotus abieticola', 'Pleurotus abieticola R.H. Petersen & K.W. Hughes', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0822618.10FU,SH0822671.10FU,SH0822679.10FU}', true),
  ('167871', 142412263, 3329703, 'Pleurotus agaves', 'Pleurotus agaves Dennis', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0071805.10FU,SH0842515.10FU}', true),
  ('167872', 142412344, 2526512, 'Pleurotus albidus', 'Pleurotus albidus (Berk.) Pegler', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0822645.10FU,SH0822684.10FU,SH0822686.10FU}', true),
  ('167877', 142412223, 2526595, 'Pleurotus australis', 'Pleurotus australis Sacc.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0009119.10FU}', true),
  ('167880', 142412133, 2526504, 'Pleurotus citrinopileatus', 'Pleurotus citrinopileatus Singer', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0131810.10FU,SH0131811.10FU}', true),
  ('167881', 201823500, 2526658, 'Pleurotus columbinus', 'Pleurotus columbinus Quél.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0822630.10FU,SH0822687.10FU}', true),
  ('213808', 142412334, 8256407, 'Pleurotus ferulaginis', 'Pleurotus ferulaginis Zervakis, Venturella & Cattarossi', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0058424.10FU}', true),
  ('1187197', 201812476, 10880558, 'Russula abietiphila', 'Russula abietiphila Wisitr., H. Lee & Y.W. Lim', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0956985.10FU}', true),
  ('172995', 151666657, 2551540, 'Russula acrolamellata', 'Russula acrolamellata McNabb', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0054858.10FU}', true),
  ('172998', 142381262, 9223923, 'Russula adusta', 'Russula adusta (Pers.) Fr.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0203984.10FU,SH0756282.10FU}', true),
  ('172999', 142381216, 2551173, 'Russula aeruginea', 'Russula aeruginea Fr.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0152380.10FU,SH0166012.10FU,SH0956588.10FU,SH0978159.10FU,SH0978162.10FU,SH0978222.10FU,SH1354686.10FU}', true),
  ('177062', 142378686, 5239928, 'Suillus acidus', 'Suillus acidus (Peck) Singer', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH0946453.10FU,SH0946475.10FU}', true),
  ('1179080', 194378146, 9651474, 'Suillus alpinus', 'Suillus alpinus X.F. Shi & P.G. Liu', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH0946489.10FU}', true),
  ('177064', 142378681, 5239915, 'Suillus americanus', 'Suillus americanus (Peck) Snell', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH0145060.10FU,SH0199589.10FU,SH1417001.10FU,SH1815367.10FU}', true),
  ('1179081', 194378145, 9813116, 'Suillus aurihymenius', 'Suillus aurihymenius X.F. Shi & P.G. Liu', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH0946463.10FU}', true),
  ('177069', 142378743, 5239894, 'Suillus brevipes', 'Suillus brevipes (Peck) Kuntze', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH0014193.10FU,SH0014194.10FU,SH0136268.10FU,SH0136269.10FU,SH0145051.10FU,SH0946459.10FU}', true),
  ('177070', 142378739, 5239913, 'Suillus caerulescens', 'Suillus caerulescens A.H. Sm. & Thiers', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Suillaceae', '{SH1815228.10FU}', true),
  ('178658', 142376197, 2548016, 'Trametes africana', 'Trametes africana Ryvarden', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0022434.10FU}', true),
  ('178663', 168982120, 2548136, 'Trametes cingulata', 'Trametes cingulata Berk.', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0090987.10FU,SH0762810.10FU}', true),
  ('187756', 142376098, 9227816, 'Trametes cinnabarina', 'Trametes cinnabarina (Jacq.) Fr.', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0022532.10FU}', true),
  ('1180170', 194373408, 8134528, 'Trametes coccinea', 'Trametes coccinea (Fr.) Hai J. Li & S.H. He', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0216277.10FU}', true),
  ('178665', 142376110, 2548276, 'Trametes cubensis', 'Trametes cubensis (Mont.) Sacc.', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0018606.10FU,SH0022300.10FU,SH0141741.10FU,SH1344945.10FU}', true),
  ('178667', 142376039, 2548397, 'Trametes cystidiata', 'Trametes cystidiata I. Lindblad & Ryvarden', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0142389.10FU}', true),
  ('748318', 201803932, 7908782, 'Trametes cystidiolophora', 'Trametes cystidiolophora B.K. Cui & H.J. Li', 'Basidiomycota', 'Agaricomycetes', 'Polyporales', 'Polyporaceae', '{SH0089021.10FU}', true),
  ('214681', 142431164, 7428375, 'Tuber alboumbilicum', 'Tuber alboumbilicum Y. Wang & Shu H. Li', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0097041.10FU}', true),
  ('1182749', 194367693, 11469120, 'Tuber alcaracense', 'Tuber alcaracense Ant. Rodr. & Morte', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0072558.10FU}', true),
  ('179581', 142430944, 5499317, 'Tuber anniae', 'Tuber anniae W. Colgan & Trappe', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0101575.10FU,SH0101589.10FU}', true),
  ('1179358', 194367703, 9670322, 'Tuber arnoldianum', 'Tuber arnoldianum Healy, Zurier & Bonito', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0073043.10FU}', true),
  ('741763', 168971972, 9738133, 'Tuber aztecorum', 'Tuber aztecorum G. Guevara, Bonito & M.E. Sm.', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0827122.10FU}', true),
  ('746787', 168971971, 9686360, 'Tuber badium', 'Tuber badium S.P. Wan', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0021021.10FU}', true),
  ('1196088', 230910175, 12177785, 'Tuber baoshanense', 'Tuber baoshanense S.P. Wan', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0066072.10FU}', true),
  ('179582', 142431283, 8261612, 'Tuber bellisporum', 'Tuber bellisporum Bonito & Trappe', 'Ascomycota', 'Pezizomycetes', 'Pezizales', 'Tuberaceae', '{SH0115417.10FU}', true),
  ('131178', 142400189, 5243447, 'Agaricus bisporus', 'Agaricus bisporus (J.E. Lange) Imbach', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0018871.10FU,SH0019038.10FU}', false),
  ('131188', 142399437, 5243458, 'Agaricus campestris', 'Agaricus campestris L.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Agaricaceae', '{SH0757139.10FU,SH1082001.10FU,SH1082108.10FU,SH1489597.10FU}', false),
  ('134440', 142369813, 5249287, 'Auricularia cornea', 'Auricularia cornea Ehrenb.', 'Basidiomycota', 'Agaricomycetes', 'Auriculariales', 'Auriculariaceae', '{SH0018291.10FU,SH0198180.10FU,SH0756412.10FU,SH1081165.10FU}', false),
  ('135306', 142376831, 5954958, 'Boletus edulis', 'Boletus edulis Bull.', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0177773.10FU}', false),
  ('137204', 142372036, 5249504, 'Cantharellus cibarius', 'Cantharellus cibarius Fr.', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0006170.10FU,SH0081040.10FU,SH0091809.10FU,SH1015092.10FU}', false),
  ('137255', 194373167, 5249533, 'Cantharellus subincarnatus', 'Cantharellus subincarnatus Eyssart. & Buyck', 'Basidiomycota', 'Agaricomycetes', 'Cantharellales', 'Cantharellaceae', '{SH0098639.10FU}', false),
  ('150774', 142380547, 5248508, 'Hericium erinaceus', 'Hericium erinaceus (Bull.) Pers.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Hericiaceae', '{SH0054320.10FU,SH0054328.10FU,SH0816532.10FU,SH0816533.10FU,SH0816541.10FU,SH1157865.10FU}', false),
  ('153770', 142385404, 2530983, 'Laccaria amethystina', 'Laccaria amethystina (Huds.) Cooke', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Hydnangiaceae', '{SH0164650.10FU,SH0164659.10FU,SH0164668.10FU,SH0164673.10FU,SH0199581.10FU,SH0976180.10FU,SH1352028.10FU,SH1352082.10FU}', false),
  ('154085', 333054571, 7925734, 'Lactarius deterrimus', 'Lactarius deterrimus Gröger', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH1332950.10FU}', false),
  ('154227', 142385430, 8122710, 'Lactarius torminosus', 'Lactarius torminosus (Schaeff.) Pers.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0154910.10FU}', false),
  ('154874', 142377882, 2524513, 'Leccinum aurantiacum', 'Leccinum aurantiacum (Bull.) Gray', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0105507.10FU,SH0105508.10FU}', false),
  ('154900', 142377876, 9141390, 'Leccinum scabrum', 'Leccinum scabrum (Bull.) Gray', 'Basidiomycota', 'Agaricomycetes', 'Boletales', 'Boletaceae', '{SH0076188.10FU,SH0100236.10FU,SH0212745.10FU,SH0883166.10FU}', false),
  ('165157', 142411139, 2534085, 'Pholiota adiposa', 'Pholiota adiposa (Batsch) P. Kumm.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0020073.10FU}', false),
  ('213703', 142411127, 9751347, 'Pholiota microspora', 'Pholiota microspora (Berk.) Sacc.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Strophariaceae', '{SH0020087.10FU,SH0210219.10FU}', false),
  ('167878', 142412340, 2526494, 'Pleurotus calyptratus', 'Pleurotus calyptratus (Lindblad) Sacc.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0015090.10FU}', false),
  ('167887', 142412177, 2526599, 'Pleurotus djamor', 'Pleurotus djamor (Rumph. ex Fr.) Boedijn', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0015076.10FU,SH0015079.10FU,SH0015080.10FU,SH0015081.10FU,SH0015083.10FU,SH0015084.10FU,SH0015085.10FU,SH0015088.10FU,SH0015089.10FU,SH0015091.10FU,SH0015093.10FU,SH0015095.10FU,SH0015097.10FU,SH0015098.10FU,SH0015099.10FU,SH0058420.10FU,SH0206042.10FU,SH0208397.10FU,SH0751220.10FU,SH0751222.10FU,SH0751231.10FU,SH0751233.10FU,SH0751238.10FU,SH0751240.10FU,SH0751249.10FU,SH0751250.10FU,SH1074580.10FU,SH1074589.10FU,SH1074609.10FU}', false),
  ('167888', 142412228, 2526564, 'Pleurotus dryinus', 'Pleurotus dryinus (Pers.) P. Kumm.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0071793.10FU,SH0071794.10FU}', false),
  ('167915', 142412266, 2526530, 'Pleurotus ostreatus', 'Pleurotus ostreatus (Jacq.) P. Kumm.', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0058396.10FU,SH0058402.10FU,SH0058404.10FU,SH0058411.10FU,SH0058412.10FU,SH0058417.10FU,SH0058422.10FU,SH0058427.10FU,SH0198121.10FU,SH0822616.10FU,SH0822624.10FU,SH0822629.10FU,SH0822631.10FU,SH0822649.10FU,SH0822654.10FU,SH0822656.10FU,SH0822657.10FU,SH0822658.10FU,SH0822660.10FU,SH0822683.10FU,SH0822688.10FU,SH1165356.10FU,SH1165361.10FU}', false),
  ('1179058', 201823398, 2545411, 'Pleurotus tuber-regium', 'Pleurotus tuber-regium (Fr.) Singer', 'Basidiomycota', 'Agaricomycetes', 'Agaricales', 'Pleurotaceae', '{SH0742526.10FU,SH1088701.10FU}', false),
  ('173257', 142381346, 3359065, 'Russula pseudocarmesina', 'Russula pseudocarmesina Buyck', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0089433.10FU,SH0089434.10FU,SH0089437.10FU,SH0089450.10FU}', false),
  ('173357', 203699810, 2551415, 'Russula vesca', 'Russula vesca Fr.', 'Basidiomycota', 'Agaricomycetes', 'Russulales', 'Russulaceae', '{SH0010147.10FU,SH0099942.10FU}', false);

-- A name or alias collision blocks creation. Attach metadata only to an
-- unambiguous species-level match, never to a specific strain.
CREATE TEMP TABLE unite001_target ON COMMIT DROP AS
WITH hits AS (
  SELECT u.gbif, s.id,
    s.organism_type='fungi' AND lower(trim(s.latin_name))=lower(u.latin)
    AND nullif(trim(s.strain_number),'') IS NULL
    AND (tx.source IS NULL OR tx.source NOT LIKE 'GBIF:%' OR tx.source='GBIF:'||u.gbif)
    AND NOT EXISTS (
      SELECT 1 FROM species_source_records r WHERE r.species_id=s.id
      AND r.raw_payload->>'gbif_species_key' <> u.gbif::text
    ) AS compatible
  FROM unite001 u CROSS JOIN species s
  LEFT JOIN taxonomies tx ON tx.id=s.taxonomy_id
  WHERE lower(trim(s.latin_name))=lower(u.latin)
     OR lower(s.slug)=replace(lower(u.latin),' ','-')
     OR tx.source='GBIF:'||u.gbif
     OR EXISTS (SELECT 1 FROM species_aliases a
                WHERE a.species_id=s.id AND lower(trim(a.alias_name))=lower(u.latin))
     OR EXISTS (SELECT 1 FROM species_source_records r WHERE r.species_id=s.id
                AND ((r.source_name='UNITE' AND r.external_id=u.taxon)
                  OR r.raw_payload->>'gbif_species_key'=u.gbif::text))
)
SELECT u.*,coalesce(h.id,gen_random_uuid()) AS species_id,h.id IS NULL AS is_new,
       'UNITE 以 '||u.latin||' 收录该种，归入 '||u.family||'。分类记录对应 '
       ||cardinality(u.sh)||' 个物种假说，首个编号为 '||u.sh[1]||'。' AS note
FROM unite001 u LEFT JOIN hits h USING(gbif)
WHERE (h.id IS NULL AND u.allow_new)
   OR (h.compatible AND NOT EXISTS (SELECT 1 FROM hits x WHERE x.gbif=h.gbif AND x.id<>h.id));

INSERT INTO taxonomies (kingdom,phylum,class_name,order_name,family,genus,species_epithet,full_path,source)
SELECT 'Fungi',phylum,class_name,order_name,family,split_part(latin,' ',1),split_part(latin,' ',2),
       concat_ws('; ','Fungi',phylum,class_name,order_name,family,split_part(latin,' ',1),latin),'GBIF:'||gbif
FROM unite001_target t WHERE is_new AND NOT EXISTS (
  SELECT 1 FROM taxonomies x WHERE x.source='GBIF:'||t.gbif
);

INSERT INTO species (id,slug,latin_name,organism_type,taxonomy_id,summary,status)
SELECT t.species_id,replace(lower(t.latin),' ','-'),t.latin,'fungi',
       (SELECT x.id FROM taxonomies x WHERE x.source='GBIF:'||t.gbif ORDER BY x.id LIMIT 1),
       t.note||'来源：UNITE Community、Abarenkov K，PlutoF（CC BY 4.0，doi:10.15468/mkpcy3）。','draft'
FROM unite001_target t WHERE t.is_new;

INSERT INTO species_source_records
  (species_id,source_name,external_id,source_url,original_scientific_name,localized_summary,raw_payload,retrieved_at)
SELECT species_id,'UNITE',taxon,'https://www.gbif.org/species/'||usage_key,scientific,note,
       jsonb_build_object('batch','unite-001','dataset_doi','10.15468/mkpcy3',
         'attribution','UNITE Community, Abarenkov K (2024). PlutoF via GBIF',
         'license','https://creativecommons.org/licenses/by/4.0/',
         'gbif_species_key',gbif,'unite_taxon_id',taxon,'sh_codes',sh,
         'sh_dois',ARRAY(SELECT '10.15156/BIO/'||code FROM unnest(sh) code),
         'review_status','pending'),DATE '2026-12-14'
FROM unite001_target
ON CONFLICT (source_name,external_id) DO NOTHING;
