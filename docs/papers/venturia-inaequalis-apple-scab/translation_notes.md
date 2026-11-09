# 翻译与证据说明

## 来源核验

- 原文来自 SCIRP *Advances in Microbiology* 文章页面：[Scab Disease Caused by *Venturia inaequalis* on Apple Trees in Kyrgyzstan and Biological Agents to Control This Disease](https://www.scirp.org/journal/paperinformation?paperid=76879)。
- DOI：10.4236/aim.2017.76035；2017 年第 7 卷，450–466 页；出版方提供 CC BY 4.0 PDF。
- NCBI Taxonomy 5025 记录 *Venturia inaequalis* 及异名 *Fusicladium pomi*、*Spilocaea pomi*。
- 论文同时研究 *Trichoderma viride* 和 *Streptomyces* sp.，但本轮按“一次只添加一个菌”的规则，只入库 *V. inaequalis*。

## 术语处理

- apple scab 译为“苹果黑星病”；conidia 译为“分生孢子”；hyper-parasitism 译为“超寄生”。
- 论文部分正文将 *Trichoderma viride* 拼写为 *Trichoderma virida*；项目在说明中保留这一差异，但按摘要和常用名称记录为 *T. viride*。
- 菌落和拮抗实验中的 `lysis zone` 译为“裂解圈”，不将其改写成抑菌圈，以保持原文观察指标。

## 分类与安全边界

- *Venturia inaequalis* 是苹果黑星病病原真菌，项目将其写入 `plant-pathogen` 功能标签，而不是作为有益生防菌。
- 论文没有给出人体生物安全等级、非靶标生态风险或正式农药注册结论；项目条目保持 `draft` 和“待安全审核”。

## 数据边界

- 病原苗期接种使用 1 × 10⁵ 分生孢子/mL，拮抗菌苗期处理使用 1 × 10⁶ 孢子或细胞/mL；果园试验病原和拮抗菌浓度更高，不能混用。
- *Trichoderma viride* 的 30%、80%、90% 和 95% 是相对对照的分生孢子量下降幅度，不是病叶面积或果实产量的下降幅度。
- 论文的果园试验重复数和气候条件有限；项目只记录为研究证据，不把结果直接写成商业产品或通用田间处方。

## 入库决策

该株符合当前项目的“植物病原真菌—培养条件—病原量化—拮抗菌筛选”数据链条，已写入迁移文件 `040_venturia_inaequalis_apple_scab_evidence.sql`。本轮只处理 *Venturia inaequalis*，下一株菌暂不处理。
