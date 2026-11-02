# 翻译与证据说明

## 来源核验

- 原文来自出版方开放获取 PDF：[Cytotoxic and Cell Proliferation Activities of Isocoumarin Derivatives Isolated from *Phialocephala scopiformis* FC-1873](https://content.scirp.org/pdf/aim_2272169.pdf)。
- DOI：10.4236/aim.2025.155020；期刊为 *Advances in Microbiology*，2025 年，第 15 卷，284–295 页。
- PDF 共 12 页，正文、表格和图注均有可提取文字；正文页码为 284–295。`paper.md` 使用 `S`、`T`、`F` 编号标记原文段落、表格和图形，并在 `source_map.json` 中映射到页码。
- 图 1–4 和表 1 已从原文 PDF 裁剪为阅读稿证据图；裁剪不改变原始数据和标注。

## 分类与术语处理

- 论文使用 *Phialocephala scopiformis*；NCBI Taxonomy 和 Species Fungorum 当前将其记录为 *Mollisia scopiformis*。项目主记录保留论文中的名称，并将现行名称写入别名和分类摘要。
- isocoumarin 译为“异香豆素”；phaeosphaerin、lignicol、demethylkigelin 等化合物名保留英文拼写。
- cytotoxicity 译为“细胞毒性”，proliferation effect 译为“细胞增殖作用”，但项目记录限定为体外 WST-1 读数。
- 论文摘要和引言/讨论部分将胰腺癌细胞系写作 PANK-1，材料与方法、图 3 和补充表写作 PANC-1。项目按实验方法和常用细胞系名称记录为 PANC-1，并保留原文差异。

## 数据边界

- 研究只支持 FC-1873 菌株的天然产物分离、体外细胞毒性和 HaCaT 细胞增殖读数，不支持临床抗肿瘤、皮肤修复、化妆品功效或人体安全性结论。
- HaCaT 的 120%–150% 结果来自 WST-1 试验；论文没有直接测定伤口愈合能力。
- P-gp、BCRP 和 MAPK 相关机制是作者根据数据库和既往研究提出的解释，文中没有用转运实验或 Western blot 直接验证。
- 论文未给出正式生物安全等级、病原性判定或职业暴露评估，因此项目记录使用“待安全审核”，状态保持为 `draft`。
- 文章中部分化合物的结构和立体化学由 HR-ESI-MS、NMR 和旋光比较支持；本项目不把这些化合物的机制或安全性外推到其他菌株。

## 入库决策

本株符合当前项目的“真菌菌株—培养条件—代谢物—功能实验”数据链条，已写入迁移文件 `035_phialocephala_scopiformis_fc1873_evidence.sql`。它作为第二个真菌条目进入项目；下一株菌暂不在本轮处理。
