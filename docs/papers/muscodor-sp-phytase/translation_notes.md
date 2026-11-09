# 翻译与证据说明

## 来源核验

- 原文来自 SCIRP *Advances in Microbiology* 文章页面：[Production and Partial Characterization of an Extracellular Phytase Produced by *Muscodor* sp. under Submerged Fermentation](https://www.scirp.org/journal/paperinformation?paperid=62944)。
- DOI：10.4236/aim.2016.61003；2016 年第 6 卷，23–32 页；出版方提供 CC BY 开放获取 PDF。
- 全文 PDF 共 10 页；正文、表格和图均可提取。阅读稿保留原文与中文对照，并将关键数据整理到“项目数据提取”。
- 图像资产从出版方 HTML 图源下载到 `assets/`，没有重绘数据；图 1 在阅读稿中对应论文 Figure 2 的四联图，前置 Figure 1 的菌落照片和水解圈图来自同一图组。

## 术语处理

- *Muscodor* sp. 保留拉丁学名，表示论文只鉴定到属级。
- phytase 译为“植酸酶”；phytic acid 译为“植酸”；enzyme index（EI）译为“酶指数”。
- U/mg protein 保留为“U/mg 蛋白”，不把比酶活误写成总酶量。
- 论文摘要写“100 isolates”和“13 endophytic fungi”，方法段写“100 filamentous fungi”和“12 endophytic fungi”；项目沿用各段原文，并在入库结论中只使用可核对的 47 株阳性和 UBSX 结果。

## 分类与安全边界

- 论文将 UBSX 放在 Xylariaceae、Ascomycetes 框架下，并使用 ITS 区域鉴定；项目记录分类路径到 Xylariales/Xylariaceae，但不擅自补写具体物种。
- GenBank 登录号 KJ425599 记录为论文提供的 ITS 序列登记号，不等同于完整基因组。
- 论文未给出正式生物安全等级、人体或动物暴露风险、非靶标生态影响和工业放大验证，因此条目保持 `draft` 与“待安全审核”。

## 数据边界

- 最佳培养条件为初始 pH 5.0、30℃、125 rpm、144 h；这组条件对应 26.51 U/mg 蛋白的最高比活。
- 小麦麸皮的 4.10 U/mg 来自附加碳源比较，不应与优化后的 26.51 U/mg 混为同一实验阶段。
- pH 和温度稳定性来自粗酶/部分纯化提取物的体外测定；不能直接推断饲料加工过程中的稳定性。
- 论文报告 EDTA、K⁺、Mg²⁺、Zn²⁺、Ca²⁺和尿素完全抑制活性；FeCl₃ 条件仍保留 86.12% 相对活性。这里保留原文结果，不推断具体抑制机制。

## 入库决策

本株符合当前项目的“真菌—菌株—培养条件—量化产酶结果”数据链条，已写入迁移文件 `038_muscodor_sp_phytase_evidence.sql`。本轮只处理 *Muscodor* sp. UBSX，下一株菌暂不处理。
