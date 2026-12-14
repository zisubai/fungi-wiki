# UNITE 具名真菌全量导入

2026-12-14 核对并导入与第 1 组相同的 UNITE 分类快照。[入库清单](入库清单.csv) 每行对应一个原始 UNITE 分类编号，列出项目学名、批次、状态和全部直接关联的 SH。按项目标识去重可统计项目条目。

| 统计范围 | 数量 |
|---|---:|
| 源清单中所有生物的 Species 记录 | 100,909 |
| 沿父级追溯到 Fungi（118934）的 Species 记录 | 37,455 |
| 直接归属于上述种级记录的物种假说（SH） | 61,047 |
| 这些来源对应的项目条目 | 37,449 |
| 本次新增的真菌草稿 | 37,106 |
| 本地库中全部真菌条目，含其他来源 | 37,498 |

### 本地结果

第一组已保存 121 条 UNITE 分类来源。本次新增草稿分 372 组，前 371 组各 100 个，最后一组 6 个。其余 228 条来源单独分 3 组，其中 226 条匹配已有名称、别名或名称变更，另 2 条为变音符号不同的拼写。原始编号均保留，名称关联仍需编辑复核。现有物种、菌株的分类来源不作为菌株功能证据。

清单覆盖 37,455 个 UNITE 分类编号。逐条对照源文件和数据库中的分类编号与 SH 编号组合，差异为零。再次执行新增为零。已发布条目和证据表的内容校验值与导入前相同。当前本地库为 019 版本，来源保存在 import_rows.raw_data，按 externalSource 等于 UNITE 查询。

### 来源、许可和处理

UNITE Community, Abarenkov K (2024). [UNITE – Unified system for the DNA based fungal species linked to the classification](https://doi.org/10.15468/mkpcy3). PlutoF，2026-12-14 经 [GBIF](https://www.gbif.org/dataset/61a5f178-b5fb-4484-b6d8-9b129739e59d) 获取。[原始 Darwin Core 归档](https://s3.hpc.ut.ee/plutof-public/original/a09b73d8-e890-4297-9e81-fc9c4cb64cee.zip)的 SHA-256 为 `4f8e15e7875b77687223c64303f120d5d5678d51d95a2883d3aaa11b507afb1a`。

另用 GBIF Secretariat (2023). [GBIF Backbone Taxonomy](https://doi.org/10.15468/39omei) 交叉核对原库部分名称变更。两项来源均采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。再分发请保留署名、来源、许可和改动说明。

项目提取真菌界具名种，整理分类层级、汇总直接关联的 SH、生成中文分类说明，并匹配项目学名与别名。分类层级未定时留空。没有将未命名 SH、种下分类或其他生物作为独立真菌物种录入。采用 UNITE 清单的命名，未逐种核实 GBIF 当前接受名。数量仅描述本快照，不代表全球已知真菌总数。

### 在其他项目库复用

从仓库根目录执行，使用已配置的 PostgreSQL 项目数据库连接。需要 psql 和 gzip。

```sh
psql -X -f scripts/import-unite-full.sql
```

[导入脚本](../../../scripts/import-unite-full.sql)读取[压缩数据](unite-fungi.tsv.gz)，在事务内执行校验、查重和分批写入。压缩数据 SHA-256 为 `13c8afcf5f5b77ad3f9100a93cbf953fe4f86ae52d952092495e920f8e854145`。有 species_source_records 表时同步写入该表。已有 UNITE 分类编号不重复创建，新增数随目标库而变化。脚本不自动发布条目。
