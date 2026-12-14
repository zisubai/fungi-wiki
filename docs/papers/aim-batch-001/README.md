# Advances in Microbiology · 第 1 组

以仓库迁移 001–081 的菌种记录为基准，100 个新物种、8 个已有物种、11 篇论文，共 120 条物种与论文关联。同一物种跨论文只计一次。

[新增物种清单](#100-个新增物种) · [已有条目的补充资料](#已有条目的补充资料) · [本地导入记录](#本地导入记录)

## 文献与定位

点击论文主题可查看每条中文结论、原表位置、论文用名和 GBIF 分类链接。每篇只保存一份整理稿。

| 主题 | 原文 | 物种关联数 |
|---|---|---:|
| [加蓬北部大型真菌利用调查](52337/paper.md) | [10.4236/aim.2014.416131](https://www.scirp.org/journal/paperinformation?paperid=52337) | 33 |
| [俄罗斯欧洲部分大型真菌的元素监测](41290/paper.md) | [10.4236/aim.2013.38A007](https://www.scirp.org/journal/paperinformation?paperid=41290) | 10 |
| [草莓根际丛枝菌根真菌](53492/paper.md) | [10.4236/aim.2015.51005](https://www.scirp.org/journal/paperinformation?paperid=53492) | 4 |
| [侧耳属菌株的出菇差异](73903/paper.md) | [10.4236/aim.2017.72010](https://www.scirp.org/journal/paperinformation?paperid=73903) | 7 |
| [大型真菌的子实体观察](81311/paper.md) | [10.4236/aim.2017.712065](https://www.scirp.org/journal/paperinformation?paperid=81311) | 11 |
| [传统发酵剂 Rabilé 中的酵母](94109/paper.md) | [10.4236/aim.2019.97040](https://www.scirp.org/journal/paperinformation?paperid=94109) | 2 |
| [圣保罗动物园堆肥中的酵母](49778/paper.md) | [10.4236/aim.2014.412088](https://www.scirp.org/journal/paperinformation?paperid=49778) | 5 |
| [马齿苋内生真菌](92405/paper.md) | [10.4236/aim.2019.95026](https://www.scirp.org/journal/paperinformation?paperid=92405) | 3 |
| [乞拉朋齐林地和退化地的土壤真菌](25845/paper.md) | [10.4236/aim.2012.24059](https://www.scirp.org/journal/paperinformation?paperid=25845) | 15 |
| [巴西卡廷加土壤真菌与单宁酶研究](41297/paper.md) | [10.4236/aim.2013.38A009](https://www.scirp.org/journal/paperinformation?paperid=41297) | 29 |
| [侧耳属真菌与油污染土壤研究](50115/paper.md) | [10.4236/aim.2014.412094](https://www.scirp.org/journal/paperinformation?paperid=50115) | 1 |

## 本地导入记录

2026-12-14 在本地 019 版本数据库导入 100 条草稿、109 条草稿证据和 11 篇论文。已有 7 个已发布物种的 10 条补充资料保存在导入记录中。该库缺少仓库后续迁移中的 *Penicillium oxalicum*，它的补证仅保存在本组文档和迁移中。

[019 兼容脚本](../../../scripts/import-aim-001-019.sql) 使用临时表衔接旧库，将来源保存在 `import_rows.raw_data`，批次文件名为 `082_aim_fungi_batch_001.sql`。脚本不修改原库表结构和迁移版本。当前分支使用 [082 迁移](../../../apps/api/migrations/082_aim_fungi_batch_001.sql)，从旧库升级时需先处理历史迁移的兼容问题。

## 100 个新增物种

| 序号 | GBIF 接受名 | 论文用名（如不同） | 论文编号与记录链接 |
|---:|---|---|---|
| 1 | [Absidia spinosa](https://www.gbif.org/species/3385789) | — | [25845](25845/paper.md#S001) |
| 2 | [Acremonium murorum](https://www.gbif.org/species/3450284) | Gliomastix murorum | [41297](41297/paper.md#S007) |
| 3 | [Afrocantharellus platyphyllus](https://www.gbif.org/species/7572245) | Cantharellus platyphyllus | [52337](52337/paper.md#S012) |
| 4 | [Agaricus campestris](https://www.gbif.org/species/5243458) | — | [41290](41290/paper.md#S009) |
| 5 | [Agrocybe cylindrica](https://www.gbif.org/species/7584583) | — | [81311](81311/paper.md#S001) |
| 6 | [Arcopilus cupreus](https://www.gbif.org/species/9693852) | Chaetomium cupreum | [41297](41297/paper.md#S005) |
| 7 | [Armillaria heimii](https://www.gbif.org/species/2536907) | — | [52337](52337/paper.md#S001) |
| 8 | [Aspergillus aculeatus](https://www.gbif.org/species/5259902) | — | [41297](41297/paper.md#S002) |
| 9 | [Aspergillus stromatoides](https://www.gbif.org/species/5259983) | — | [41297](41297/paper.md#S003) |
| 10 | [Aspergillus tamarii](https://www.gbif.org/species/5260043) | — | [41297](41297/paper.md#S004) |
| 11 | [Auricularia cornea](https://www.gbif.org/species/5249287) | — | [52337](52337/paper.md#S002) |
| 12 | [Boletus edulis](https://www.gbif.org/species/5954958) | — | [41290](41290/paper.md#S001) |
| 13 | [Candida heliconiae](https://www.gbif.org/species/3480324) | — | [94109](94109/paper.md#S001) |
| 14 | [Candida olivae](https://www.gbif.org/species/8243290) | — | [49778](49778/paper.md#S003) |
| 15 | [Cantharellus cibarius](https://www.gbif.org/species/5249504) | — | [41290](41290/paper.md#S002) |
| 16 | [Cantharellus congolensis](https://www.gbif.org/species/5467112) | — | [52337](52337/paper.md#S003) |
| 17 | [Cantharellus croceifolius](https://www.gbif.org/species/5249558) | — | [52337](52337/paper.md#S004) |
| 18 | [Cantharellus defibulatus](https://www.gbif.org/species/5249565) | — | [52337](52337/paper.md#S005) |
| 19 | [Cantharellus densifolius](https://www.gbif.org/species/5249604) | — | [52337](52337/paper.md#S006) |
| 20 | [Cantharellus floridulus](https://www.gbif.org/species/5249526) | — | [52337](52337/paper.md#S007) |
| 21 | [Cantharellus goossensiae](https://www.gbif.org/species/5466926) | — | [52337](52337/paper.md#S008) |
| 22 | [Cantharellus isabellinus](https://www.gbif.org/species/5249569) | — | [52337](52337/paper.md#S009) |
| 23 | [Cantharellus luteopunctatus](https://www.gbif.org/species/5249535) | — | [52337](52337/paper.md#S010) |
| 24 | [Cantharellus microcibarius](https://www.gbif.org/species/5467054) | — | [52337](52337/paper.md#S011) |
| 25 | [Cantharellus ruber](https://www.gbif.org/species/5467169) | — | [52337](52337/paper.md#S013) |
| 26 | [Cantharellus rufopunctatus](https://www.gbif.org/species/7241866) | — | [52337](52337/paper.md#S014) |
| 27 | [Cantharellus subincarnatus](https://www.gbif.org/species/5249533) | — | [52337](52337/paper.md#S015) |
| 28 | [Curvularia pallescens](https://www.gbif.org/species/2616087) | — | [41297](41297/paper.md#S006) |
| 29 | [Entrophospora claroidea](https://www.gbif.org/species/12203831) | Claroideoglomus claroideum | [53492](53492/paper.md#S001) |
| 30 | [Favolus tenuiculus](https://www.gbif.org/species/5246358) | — | [52337](52337/paper.md#S016) |
| 31 | [Funneliformis mosseae](https://www.gbif.org/species/7578300) | — | [53492](53492/paper.md#S003) |
| 32 | [Gerronema hungo](https://www.gbif.org/species/3320198) | — | [52337](52337/paper.md#S017) |
| 33 | [Gibellulopsis nigrescens](https://www.gbif.org/species/2569088) | Verticillium nigrescens | [25845](25845/paper.md#S009) |
| 34 | [Gongronella butleri](https://www.gbif.org/species/2558212) | — | [41297](41297/paper.md#S008) |
| 35 | [Gymnopilus zenkeri](https://www.gbif.org/species/3342980) | — | [52337](52337/paper.md#S018) |
| 36 | [Hypsizygus marmoreus](https://www.gbif.org/species/2530653) | — | [81311](81311/paper.md#S002) |
| 37 | [Laccaria amethystina](https://www.gbif.org/species/2530983) | — | [52337](52337/paper.md#S019) |
| 38 | [Lactarius torminosus](https://www.gbif.org/species/8122710) | — | [41290](41290/paper.md#S007) |
| 39 | [Lactifluus gymnocarpus](https://www.gbif.org/species/7504138) | Lactarius gymnocarpus | [52337](52337/paper.md#S020) |
| 40 | [Leccinum aurantiacum](https://www.gbif.org/species/2524513) | — | [41290](41290/paper.md#S004) |
| 41 | [Leccinum scabrum](https://www.gbif.org/species/9141390) | — | [41290](41290/paper.md#S003) |
| 42 | [Lentinus brunneofloccosus](https://www.gbif.org/species/3364127) | — | [52337](52337/paper.md#S021) |
| 43 | [Marasmius bekolacongoli](https://www.gbif.org/species/7243729) | — | [52337](52337/paper.md#S023) |
| 44 | [Neonothopanus hygrophanus](https://www.gbif.org/species/7836152) | Nothopanus hygrophanus | [52337](52337/paper.md#S024) |
| 45 | [Paxillus involutus](https://www.gbif.org/species/5240002) | — | [41290](41290/paper.md#S008) |
| 46 | [Penicillium adametzii](https://www.gbif.org/species/10749288) | — | [41297](41297/paper.md#S009) |
| 47 | [Penicillium aurantiogriseum](https://www.gbif.org/species/2597954) | — | [41297](41297/paper.md#S010) |
| 48 | [Penicillium brevicompactum](https://www.gbif.org/species/2597936) | — | [25845](25845/paper.md#S003) |
| 49 | [Penicillium canescens](https://www.gbif.org/species/2597714) | — | [41297](41297/paper.md#S011) |
| 50 | [Penicillium chermesinum](https://www.gbif.org/species/2597873) | Penicillium indicum | [92405](92405/paper.md#S002) |
| 51 | [Penicillium citreonigrum](https://www.gbif.org/species/2597594) | — | [41297](41297/paper.md#S012)、[92405](92405/paper.md#S003) |
| 52 | [Penicillium decumbens](https://www.gbif.org/species/2597979) | — | [25845](25845/paper.md#S013)、[41297](41297/paper.md#S013) |
| 53 | [Penicillium glabrum](https://www.gbif.org/species/2597849) | — | [25845](25845/paper.md#S010)、[41297](41297/paper.md#S014) |
| 54 | [Penicillium implicatum](https://www.gbif.org/species/2597977) | — | [41297](41297/paper.md#S015) |
| 55 | [Penicillium janczewskii](https://www.gbif.org/species/10737715) | — | [25845](25845/paper.md#S012)、[41297](41297/paper.md#S016) |
| 56 | [Penicillium lanosum](https://www.gbif.org/species/2597952) | — | [41297](41297/paper.md#S017) |
| 57 | [Penicillium lapidosum](https://www.gbif.org/species/2597661) | — | [41297](41297/paper.md#S018) |
| 58 | [Penicillium lividum](https://www.gbif.org/species/2597919) | — | [41297](41297/paper.md#S019) |
| 59 | [Penicillium melinii](https://www.gbif.org/species/2597698) | — | [41297](41297/paper.md#S020) |
| 60 | [Penicillium montanense](https://www.gbif.org/species/4910993) | — | [41297](41297/paper.md#S021) |
| 61 | [Penicillium nalgiovense](https://www.gbif.org/species/2597693) | — | [25845](25845/paper.md#S002) |
| 62 | [Penicillium ochrochloron](https://www.gbif.org/species/2597616) | — | [92405](92405/paper.md#S001) |
| 63 | [Penicillium osmophilum](https://www.gbif.org/species/2597822) | Eupenicillium osmophilum | [25845](25845/paper.md#S008) |
| 64 | [Penicillium pinophilum](https://www.gbif.org/species/8270454) | — | [25845](25845/paper.md#S015)、[41297](41297/paper.md#S023) |
| 65 | [Penicillium purpurogenum](https://www.gbif.org/species/2597585) | — | [25845](25845/paper.md#S011)、[41297](41297/paper.md#S024) |
| 66 | [Penicillium restrictum](https://www.gbif.org/species/2597648) | — | [41297](41297/paper.md#S025) |
| 67 | [Penicillium sacculum](https://www.gbif.org/species/5260171) | — | [25845](25845/paper.md#S004) |
| 68 | [Penicillium spinulosum](https://www.gbif.org/species/2597887) | — | [41297](41297/paper.md#S026) |
| 69 | [Penicillium vulpinum](https://www.gbif.org/species/2598018) | — | [41297](41297/paper.md#S028) |
| 70 | [Penicillium waksmanii](https://www.gbif.org/species/10713423) | — | [41297](41297/paper.md#S029) |
| 71 | [Pholiota adiposa](https://www.gbif.org/species/2534085) | — | [81311](81311/paper.md#S003) |
| 72 | [Pholiota microspora](https://www.gbif.org/species/9751347) | — | [81311](81311/paper.md#S004) |
| 73 | [Pichia heedii](https://www.gbif.org/species/3479472) | — | [49778](49778/paper.md#S002) |
| 74 | [Pichia kluyveri](https://www.gbif.org/species/3479491) | — | [49778](49778/paper.md#S001) |
| 75 | [Pleurotus calyptratus](https://www.gbif.org/species/2526494) | — | [73903](73903/paper.md#S003) |
| 76 | [Pleurotus cornucopiae](https://www.gbif.org/species/7830030) | — | [73903](73903/paper.md#S002)、[81311](81311/paper.md#S009) |
| 77 | [Pleurotus cystidiosus](https://www.gbif.org/species/2526556) | — | [73903](73903/paper.md#S004) |
| 78 | [Pleurotus djamor](https://www.gbif.org/species/2526599) | — | [73903](73903/paper.md#S001) |
| 79 | [Pleurotus dryinus](https://www.gbif.org/species/2526564) | — | [73903](73903/paper.md#S006) |
| 80 | [Pleurotus eryngii](https://www.gbif.org/species/9075265) | — | [73903](73903/paper.md#S005)、[81311](81311/paper.md#S010) |
| 81 | [Pleurotus tuber-regium](https://www.gbif.org/species/2545411) | Lentinus tuber-regium | [52337](52337/paper.md#S022) |
| 82 | [Rhizophagus fasciculatus](https://www.gbif.org/species/8375208) | — | [53492](53492/paper.md#S002) |
| 83 | [Rhodosporidiobolus odoratus](https://www.gbif.org/species/9647896) | Sporobolomyces odoratus | [94109](94109/paper.md#S002) |
| 84 | [Rhodotorula glutinis](https://www.gbif.org/species/2556470) | — | [49778](49778/paper.md#S004) |
| 85 | [Russula pseudocarmesina](https://www.gbif.org/species/3359065) | — | [52337](52337/paper.md#S025) |
| 86 | [Russula vesca](https://www.gbif.org/species/2551415) | — | [41290](41290/paper.md#S006) |
| 87 | [Sarocladium terricola](https://www.gbif.org/species/7585530) | Acremonium terricola | [41297](41297/paper.md#S001) |
| 88 | [Scutellospora dipurpurescens](https://www.gbif.org/species/3311399) | — | [53492](53492/paper.md#S004) |
| 89 | [Sparassis crispa](https://www.gbif.org/species/2550247) | — | [81311](81311/paper.md#S005) |
| 90 | [Suillus luteus](https://www.gbif.org/species/7777157) | — | [41290](41290/paper.md#S005) |
| 91 | [Talaromyces flavus](https://www.gbif.org/species/2597897) | — | [25845](25845/paper.md#S007) |
| 92 | [Talaromyces verruculosus](https://www.gbif.org/species/8155988) | Penicillium verruculosum | [25845](25845/paper.md#S014)、[41297](41297/paper.md#S027) |
| 93 | [Termitomyces fuliginosus](https://www.gbif.org/species/3347384) | — | [52337](52337/paper.md#S026) |
| 94 | [Termitomyces globulus](https://www.gbif.org/species/2530634) | — | [52337](52337/paper.md#S027) |
| 95 | [Termitomyces mammiformis](https://www.gbif.org/species/2530619) | — | [52337](52337/paper.md#S028) |
| 96 | [Termitomyces microcarpus](https://www.gbif.org/species/2530625) | — | [52337](52337/paper.md#S029) |
| 97 | [Termitomyces robustus](https://www.gbif.org/species/2530596) | — | [52337](52337/paper.md#S030) |
| 98 | [Termitomyces striatus](https://www.gbif.org/species/3347354) | — | [52337](52337/paper.md#S031) |
| 99 | [Trichoderma koningii](https://www.gbif.org/species/5251362) | — | [25845](25845/paper.md#S005) |
| 100 | [Trogia infundibuliformis](https://www.gbif.org/species/3320673) | — | [52337](52337/paper.md#S032) |

## 已有条目的补充资料

| 物种 | 文献定位 | 结论 |
|---|---|---|
| *Volvariella volvacea* | [52337 · 表 3](52337/paper.md#S033) | 加蓬北部的八个受访群体中，有 3 个报告食用该菌。这项调查不构成食用安全鉴定。 |
| *Pleurotus ostreatus* | [41290 · 表 3](41290/paper.md#S010) | 俄罗斯欧洲部分的调查报告了该菌样本的微量元素浓度，表列样本量为 21。 |
| *Pleurotus ostreatus* | [73903 · 表 1、表 2、表 3 及讨论](73903/paper.md#S007) | 研究区分了商业菌株 N001 和野生来源菌株 H-5，分别记录了两潮子实体的表现。 |
| *Lentinula edodes* | [81311 · 表 1（J）、图 2（j）](81311/paper.md#S006) | 论文图 2（j）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。 |
| *Grifola frondosa* | [81311 · 表 1（G）、图 2（g）](81311/paper.md#S007) | 论文图 2（g）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。原文拼作 Glifola frondosa，名称按属名校正。 |
| *Hericium erinaceus* | [81311 · 表 1（H）、图 2（h）](81311/paper.md#S008) | 论文图 2（h）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。 |
| *Pleurotus ostreatus* | [81311 · 表 1（Q）、图 2（q）](81311/paper.md#S011) | 论文图 2（q）记录了该菌在陶瓷珠基质上的子实体。该观察本身不能证明产量提高。 |
| *Debaryomyces hansenii* | [49778 · 表 2](49778/paper.md#S005) | 圣保罗动物园堆肥酵母名录将 USM 399、404、405 和 406 归入该种。表中的分类记录不能证明修复能力。 |
| *Trichoderma harzianum* | [25845 · 表 2](25845/paper.md#S006) | 作者在乞拉朋齐的林地和退化地土样中记录到该菌，列出了分季节的相对丰度。 |
| *Penicillium oxalicum* | [41297 · 表 1](41297/paper.md#S022) | 巴西卡廷加土壤调查在旱季样本中记录到该菌。该文的酶学结果不外推至整个物种。 |
| *Pleurotus ostreatus* | [50115 · 表 1 与结论](50115/paper.md#S001) | 油污染土壤模拟试验中，作者报告糙皮侧耳组的石油烃含量下降。结果限于实验体系，未验证现场修复效果。 |

## 收录与复核

2026-12-14 从 [AIM 期刊](https://www.scirp.org/journal/aim/) 的论文中选取食品资源、发酵、农业生态、环境和工业酶相关的物种记录。核对论文原表与正文，再按 [GBIF](https://www.gbif.org/) 的种级精确匹配结果归并。分类键用于对齐名称，不能代替对原标本的重新鉴定。

每个新种只建一条草稿，13 个异名保留为检索别名。不同分离物、变种或同一论文的多次观察不单独计数。未从文中推测中文名、安全等级、功能标签或培养参数。未经专家复核的草稿证据暂按 low、0 分保存，不计为专家确认。

已发布条目的补充结论先进入 species_source_records，审阅时可按 raw_payload 中的 batch 值 aim-001 查询。草稿另写入 evidences。原条目的状态、摘要、菌株和已有关联均保留。实际新增数取决于目标库中已有的学名、异名、分类键和 DOI。

## 排除和合并记录

- [巴西土壤调查](41297/paper.md) 中的 Penicillium simplicissimum 与库中 Penicillium janthinellum 在 [GBIF 分类键 2597804](https://www.gbif.org/species/2597804) 上重叠，且库中为特定菌株，跳过。P. minioluteum 与 Talaromyces minioluteus 指向同一分类键，原表分列两项，暂缓收录。原表有重复的 URM 编号，未据此写入菌株号。
- [加蓬调查](52337/paper.md) 的 Cantharellus rufopunctatus 两个变种合并，Termitomyces striatus 的种下记录也合并。食用调查只反映受访群体的记录。
- Marasmius buzungulo、Funneliformis caledonium、Funneliformis constrictum、Candida pseudorhangii 和 Absidia cylindropora 只得到模糊匹配，Acremonium cellulolyticus 仅匹配到属，暂不收录。
- 侧耳属研究未明确与库中 Pleurotus pulmonarius CCB20 为同一菌株，未向该条目追加证据。两篇论文对杏鲍菇的出菇观察不同，分别保留各自范围。
