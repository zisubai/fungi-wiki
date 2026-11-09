# 翻译与证据说明

## 来源核验

- 原文来自 SCIRP *Advances in Microbiology* 文章页面：[Diagnosis and Control of *Harpophora maydis*, the Cause of Late Wilt in Maize](https://www.scirp.org/journal/paperinformation?paperid=42212)。
- DOI：10.4236/aim.2014.42014；2014 年第 4 卷，94–105 页；出版方提供 CC BY 开放获取 PDF。
- NCBI Taxonomy 80373 当前页面使用名称 *Magnaporthiopsis maydis*；项目保留论文中的 *Harpophora maydis* 作为主显示名，并把当前名和历史异名写入别名。
- 图件从 SCIRP HTML 图源下载到 `assets/`。论文 Figure 1–6 在阅读稿中放在对应结果段落附近；Table 1 的长表图件保留在资产目录，但未把所有商品化药剂信息作为菌种核心数据写入数据库。

## 术语处理

- late wilt 译为“晚枯病”；black bundle disease 译为“黑束病”。
- pathogenicity 译为“致病性”；virulence 译为“致病力”，不把它翻成“毒力”以避免与昆虫病原研究中的用法混淆。
- colony agar disks 译为“菌落琼脂块”；hyphae inocula 译为“菌丝接种物”。
- Flutriafol、Azoxystrobin、Prochloraz、Boscalid 和 Pyraclostrobin 保留通用英文药剂名，避免未经核对的中文商品名。

## 分类与安全边界

- 论文将该病原置于 Gaeumannomyces–Harpophora 复合群，并使用 *Harpophora maydis*；NCBI 当前名称为 *Magnaporthiopsis maydis*。项目不把名称差异误判为两种独立真菌。
- 该菌是玉米植物病原。论文没有给出人体生物安全等级、非靶标生物风险、田间释放或药剂注册信息，因此条目保持 `draft`。

## 数据边界

- 平板试验在 10 mg/L 活性成分下报告显著抑制（P < 1 × 10⁻⁵），但文章图表并未给每个药剂在所有浓度下提供完整数值表；项目不从柱状图反推精确均值。
- 离体根试验报告无药剂对照感染丝长度超过处理组两倍，但没有在正文中给出统一的长度数值；项目保留相对结果。
- 幼苗试验以根长和病原特异性 PCR 条带作为结果，Flutriafol 使病原 DNA 低于检测阈值；这不等于植株已获得田间治愈或产量恢复。

## 入库决策

该株符合当前项目的“植物病原真菌—菌株—培养条件—分子诊断—致病性—药剂抑制”数据链条，已写入迁移文件 `039_harpophora_maydis_late_wilt_evidence.sql`。本轮只处理 *Harpophora maydis*，下一株菌暂不处理。
