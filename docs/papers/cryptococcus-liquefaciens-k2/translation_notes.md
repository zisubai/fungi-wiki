# 翻译与数据提取说明

## 本轮对象

- 菌株：K2
- 论文名：*Cryptococcus liquefaciens*；Figure 8 图注拼写为 *Cryptococcus liquefacience*
- NCBI 当前名称：*Naganishia liquefaciens*
- 序列登录号：LC438616
- 数据库分类号：NCBI Taxonomy 104408

## 名称处理

项目没有把论文中的 *Cryptococcus liquefaciens* 直接当作当前主名，而是核对 LC438616 的 NCBI 序列记录后采用 *Naganishia liquefaciens*。论文名称、图注拼写变体和 K2 菌株编号均保留为别名，避免后续按旧名称检索时漏掉该条目。

## 证据边界

论文支持：28S rRNA D1/D2 序列一致性 100%、LC438616、初始 pH 4–8 下较高生长、培养 3 d 后终点 pH 数据，以及 K2 发酵阴性。

论文不支持：K2 的乙醇产量、污染物降解、真实酸性废水处理、固定化反应器性能、长期连续运行、工业放大、完整基因组安全评价或开放环境投放。

## 翻译取舍

“final pH”统一译为“终点 pH”；“fermentation negative”译为“发酵阴性”；“broad range of pH tolerance”译为“宽范围 pH 耐受性”。原文的 Figure 8 拼写错误没有在正文中悄悄改掉，而是在中文说明中显式保留并与 Table 2 的名称差异对照。

## 本项目录入

本轮只添加 `ph-neutralization` 功能，不添加 `fermentation`。条目状态为 `draft`，安全级别为“待安全审核”，证据分数为 80。
