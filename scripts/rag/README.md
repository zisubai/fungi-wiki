# 公开百科检索评测 · 2026-12-15

建议保留关键词检索作为主路径。混合检索在本轮的首位命中率与关键词持平，纯向量对学名和编号不稳定。还没有证据表明值得切换线上搜索。

线上只读快照有 200 条公开记录。清洗采用 Unicode NFKC、空白归一化、同条目名称去重、剔除演示或无标题文献、按 DOI、PMID 或标题去重。移除 78 个重复名称，排除 2 个文献条目，另去重 1 个。SQLite 保存 200 个名称片段、120 个分类片段和 119 个书目片段，每段包括 512 维归一化向量、条目链接和可用的来源。未纳入草稿、私人数据、论文全文和实验操作。

## 结果

下表为首位命中率。先按片段排序，再按物种去重。共享编号命中任一对应条目即计分。

| 查询 | 题数 | 本地关键词 | 纯向量 | 加权混合 |
|---|---:|---:|---:|---:|
| 学名 | 200 | 100% | 58.5% | 100% |
| 中文名 | 108 | 100% | 100% | 100% |
| 别名 | 18 | 100% | 22.2% | 100% |
| DOI | 21 | 100% | 9.5% | 100% |
| PMID | 20 | 100% | 0% | 100% |
| 学名相邻字母换位 | 194 | 99.0% | 45.9% | 99.0% |
| 人工问句 | 12 | 100% | 83.3% | 100% |
| 追加问句 | 8 | 100% | 87.5% | 100% |

581 道正例里，混合首位命中 579 道，前五命中全部。41 条编号查询都返回了含编号的文献锚点，未核验外部网页全文。10 道负例里混合检索拒答 9 道，关键词空结果 4 道，纯向量 0 道。一次本机热运行编码及三种排序合计 P50 为 0.55 ms，P95 为 0.87 ms，不含网络、模型加载和答案拼接。

错拼 Absidia cylindrosproa 和 Absidia sloi 都未排到首位。问二年残孔菌的股票代码时仍返回同名资料，说明名称匹配不能保证问题可回答。抽取式回答摘录一个片段并附链接，没有调用生成模型。分类问句曾只返回名称，现优先使用分类片段。

561 道正例取自索引字段或其拼写变体。问句由开发者依据摘要编写，部分题目参与调权和选段修正，追加题也已查看。结果仅作回归基线，不能代表真实用户问答准确率。下一轮应用独立匿名问句检查证据支持率、跨条目召回和拒答率。

## 复现

在仓库根目录运行。使用只读 PostgreSQL 连接并先确认目标库。原始快照和向量库仅保存在本机，重新导出后需重建索引，避免保留已下架的条目。模型由 index.py 校验 SHA-256。

```sh
mkdir -p tmp/rag/model
uv venv --python 3.12 tmp/rag/venv
uv pip install --python tmp/rag/venv/bin/python numpy==2.5.5 onnxruntime==1.32.0 tokenizers==0.23.3
base=https://huggingface.co/Xenova/bge-small-zh-v1.5/resolve/75c43b069aac4d136ba6bc1122f995fedcfd2781
curl -fsSL "$base/onnx/model_int8.onnx" -o tmp/rag/model/model.onnx
curl -fsSL "$base/tokenizer.json" -o tmp/rag/model/tokenizer.json
psql -XqAt -v ON_ERROR_STOP=1 -f scripts/rag/export.sql > tmp/rag/public.jsonl
tmp/rag/venv/bin/python scripts/rag/index.py build
tmp/rag/venv/bin/python scripts/rag/evaluate.py
tmp/rag/venv/bin/python scripts/rag/index.py '二年残孔菌属于什么科'
```

逐题结果写入 tmp/rag/results.jsonl。每行包含预期条目、三种排序前五名和抽取答案。
