# 翻译与证据说明

## 来源核验

- 原文来自出版方开放获取 PDF：[New *Beauveria bassiana* Strains from Kyrgyzstan with Endophytic and Insecticidal Activities](https://www.scirp.org/pdf/aim20241410_12272091.pdf)。
- DOI：10.4236/aim.2024.1410033；期刊为 *Advances in Microbiology*，2024 年，第 14 卷，469–492 页。
- 论文页面：[SCIRP paper information](https://www.scirp.org/journal/paperinformation?paperid=136580)。
- PDF 共 24 个页面，正文和图注可提取；`paper.md` 使用 `S` 和 `F` 编号标记原文段落与图形，并在 `source_map.json` 中映射到出版页码。
- 图 1–14 已从原文 PDF 页面裁剪为阅读稿证据图；裁剪不改变原始图形数据和标注。

## 术语处理

- *Beauveria bassiana* 译为“球孢白僵菌”，同时保留拉丁学名；菌株 Col-2、VT、12K 不翻译。
- `conidia/mL` 保留为 `conidia/mL`，避免把论文中单位排版问题改写成不同实验单位。
- `endophytic` 译为“植物内生的”，`colonization` 译为“定殖”，`bioinoculation` 译为“生物接种”。
- 论文摘要将 LC50 单位排版为 `conidia/mL−1`，项目正文按实验语境统一写成 `conidia/mL`，并在证据边界中保留原始文献限定。

## 分类与安全边界

- 项目沿用 NCBI Taxonomy ID 176275 和 Ascomycota、Sordariomycetes、Hypocreales、Cordycipitaceae、*Beauveria* 分类路径。
- 论文对分离株进行了形态学、ITS、部分 18S rDNA 和 EF1-α 分子鉴定；Col-2 的序列编号为 KY973650。
- 论文未给出正式生物安全等级、田间释放、非靶标生物和人体暴露评估；因此迁移不覆盖原有安全字段，档案仍要求菌株级安全审核。

## 数据边界

- 培养数据来自 25℃、15 d 的谷物固态培养；液体预培养为 28℃、48 h。
- 植物定殖实验使用 1 × 10^6 spores/mL，最后一次处理 60 d 后取样，报告的是组织再分离率。
- 苹果蚜和白粉虱杀虫试验使用 1 × 10^6–1 × 10^8 conidia/mL；Col-2 的 LC50/LT50 仅对相应靶标和实验条件成立。
- 幼苗增高和实验室害虫死亡率不能直接外推为田间增产、田间防治、公共卫生收益或人体安全。

## 入库决策

本株符合当前项目的“真菌菌株—培养基—产孢量—植物内生定殖—昆虫病原/生防实验”数据链条。已有目录条目被补充菌株级证据，保留原有球孢白僵菌名称和发布状态；新增证据写入迁移文件 `037_beauveria_bassiana_kyrgyzstan_evidence.sql`。本轮只处理 *Beauveria bassiana*，下一株菌暂不处理。
