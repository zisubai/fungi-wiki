# 翻译与证据说明

## 来源核验

- 原文来自出版方开放获取 PDF：[Assessment of Local Substrates from Burkina Faso for the Growth of Entomopathogenic Fungi *Metarhizium pingshaense* for Malaria Vector Control Perspectives](https://content.scirp.org/pdf/aim2025152_42272143.pdf)。
- DOI：10.4236/aim.2025.152010；期刊为 *Advances in Microbiology*，2025 年，第 15 卷，126–135 页。
- PDF 共 10 页，正文、图和图注均可提取；正文页码为 126–135。`paper.md` 使用 `S` 和 `F` 编号标记原文段落与图形，并在 `source_map.json` 中映射到页码。
- 图 1–3 已从原文 PDF 裁剪为阅读稿证据图；裁剪不改变原始数据和标注。

## 术语处理

- *Metarhizium pingshaense* 保留拉丁学名，避免在当前项目中擅自指定中文俗名。
- MFL 统一译为“玉米糊”；含罗望子和不含罗望子的版本分别保留。
- virulence 译为“毒力”，但本文的主要毒力指标是感染后蚊虫死亡率。
- 论文报告的接种最终浓度为 `1 × 10^7`，没有单位；项目保留原始信息，不补写成孢子/mL。

## 分类与安全边界

- NCBI Taxonomy 记录 *Metarhizium pingshaense* 的 Taxonomy ID 为 1278899，分类路径为 Ascomycota、Sordariomycetes、Hypocreales、Clavicipitaceae、*Metarhizium*。
- Species Fungorum 的名称页面可能将该名称作为 *Metarhizium anisopliae* 的异名处理；项目保留论文名称，并在后续人工审核时确认分类口径，不据此改写实验材料名称。
- 论文没有给出 S10/S26 的具体首次采集地点和宿主来源；项目没有补写这些信息。
- 论文未给出正式生物安全等级、田间释放、非靶标生物和人体暴露评估；条目保持 `draft` 和“待安全审核”。

## 数据边界

- 生长数据来自 27℃、8 d 的培养皿实验；毒力数据来自 150 只雌性 *Anopheles coluzzii* 的喷雾感染实验，主要比较 10 d 死亡率并持续监测 14 d。
- S10 和 S26 的培养基响应不同：豆类基质对 S26 与 PDA 相当，但 S10 在 PDA 上的死亡率高于豆类基质。
- 实验室蚊虫死亡率不能直接等同于田间灭蚊效果、疟疾传播下降或公共卫生收益。

## 入库决策

本株符合当前项目的“真菌菌株—培养基—生长结果—昆虫病原/生防实验”数据链条，已写入迁移文件 `036_metarhizium_pingshaense_s10_s26_evidence.sql`。本轮只处理 *Metarhizium pingshaense*，下一株菌暂不处理。
