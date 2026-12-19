# 真菌分类资料第 1 批

[导入清单](fungi-001.csv) 收录 1,010 个种，覆盖 377 属、186 科。来源为项目已有的 [NCBI Taxonomy](https://www.ncbi.nlm.nih.gov/taxonomy) 分类快照和 [iNaturalist](https://www.inaturalist.org/taxa) 分类导出。每行的 ncbi 和 inat 分别为对应物种的数字编号。中文俗名来自 iNaturalist 的简体中文表，不代表审定名。

只选两个库均有唯一学名匹配、同属真菌界且门纲目科属一致的种级记录。排除与线上条目、别名、NCBI 异名及既有来源重合的候选，保留具有唯一且未重复的中文名的记录。项目中的种级条目不代表实物菌株；未填充功能、安全等级或论文结论。

在仓库根目录运行 `psql -X "$DATABASE_URL" -f scripts/import-fungi-catalog.sql` 可试导入并回滚。增加 `-v publish=1` 正式写入。脚本跳过重名条目，来源冲突会中止事务。两个来源的 raw_payload.batch 均为 fungi-001。

## 原始快照 SHA-256

- names.dmp  `6f2e1e536caf66bdb9ba2cd43966205bacc410360f8c364177651bbf9fc47ae6`
- nodes.dmp  `7d4b9542c8532732573ca8597f8d937181a5a5b37e62da47bbec5c3b01b861dc`
- inat.zip  `e7901520bc36329dc3f8f24fb9175b729b832252576e8e619ce4cd28271b2961`
