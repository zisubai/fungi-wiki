# Fungi Wiki API

Go 后端服务，当前已接入 PostgreSQL，并提供菌种 CRUD API。

## 本地启动数据库

优先使用项目脚本，避免和本机已有 PostgreSQL 的 5432 端口冲突：

```bash
./scripts/db-up.sh
```

如果本机支持 Docker Compose，也可以执行：

```bash
docker compose up -d postgres
```

数据库默认连接：

```text
postgres://fungi:fungi@localhost:55432/fungi_wiki?sslmode=disable
```

API 启动时自动执行尚未应用的迁移：

```text
apps/api/migrations/*.sql
```

执行记录保存在 `schema_migrations`，历史迁移通过 SHA-256 校验，已有 001–004 数据库会自动建立基线。新增迁移后重启 API 即可。

## 启动 API

```bash
DATABASE_URL="postgres://fungi:fungi@localhost:55432/fungi_wiki?sslmode=disable" go run ./cmd/server
```

首次启动会根据以下环境变量创建或更新初始化管理员密码：

```text
JWT_SECRET=replace-with-a-long-random-secret
ADMIN_EMAIL=admin@fungi.local
ADMIN_PASSWORD=admin123456
```

默认值仅供本地开发，部署时必须修改 `JWT_SECRET` 和 `ADMIN_PASSWORD`。

生产部署必须设置 `APP_ENV=production`。服务会在连接数据库前校验配置，并拒绝短于 32 字符的 JWT 密钥、短于 12 字符或仍为默认值的管理员密码，以及空值或通配符 CORS 来源。

`LOGIN_RATE_LIMIT_PER_MINUTE`、`SEARCH_RATE_LIMIT_PER_MINUTE` 和 `RECOMMENDATION_RATE_LIMIT_PER_MINUTE` 分别控制认证、搜索和推荐接口的单 IP 每分钟配额。

`METRICS_ENABLED=true` 会启用 `/metrics` Prometheus 指标端点。该端点不包含菌种或用户内容，但生产部署仍应通过内网或网关访问控制加以保护。

`SECURITY_AUDIT_RETENTION_DAYS` 控制安全事件保留天数，默认 180 天。API 会在启动时及每 24 小时删除超过保留期的事件，生产环境禁止设为 0。

安全事件表为 append-only。数据库触发器拒绝直接更新和删除；自动保留期任务通过 `cleanup_expired_security_events` 受控函数清理到期记录。

新增安全事件时，数据库会在事务锁内分配链序号并计算 SHA-256 前序哈希和事件哈希。`GET /api/admin/security-events/integrity` 可重新计算并校验哈希链，返回检查数量和首个异常事件 ID。

## 登录与角色权限

```text
POST /api/auth/login
GET  /api/auth/me
GET  /api/admin/users
POST /api/admin/users
GET  /api/me/design-projects
POST /api/me/design-projects
PUT  /api/me/design-projects/:projectId
DELETE /api/me/design-projects/:projectId
GET  /api/pathways
GET  /api/pathways/:id
GET  /api/me/design-projects/:projectId/pathways
PUT  /api/me/design-projects/:projectId/pathways
DELETE /api/me/design-projects/:projectId/pathways/:pathwayId
```

- `operator`：维护菌种、标签、培养条件、文献证据和批量导入。
- `expert`：查看待审核数据并执行通过或驳回。
- `admin`：拥有全部权限，并可创建账号。

设计项目接口要求普通登录态并按 `owner_id` 隔离。用户只能修改或删除自己的草稿；候选底盘必须是已发布模式菌，风险摘要由后端根据安全等级生成。

公开通路接口只返回 `published` 数据。运营端通过 `/api/admin/pathways` 维护通路；项目关联接口校验项目所有者、草稿状态及通路发布状态。

所有 `/api/admin/*` 请求必须携带 `Authorization: Bearer <token>`。

也可以在项目根目录执行：

```bash
npm run dev:api
```

## 用户端接口

```text
GET /healthz
GET /readyz
GET /api/species
GET /api/species?q=促生
GET /api/species/bacillus-subtilis
```

用户端列表支持多条件联合筛选：

```text
GET /api/species?functionTag=biocontrol&temperature=30&ph=7.0&safetyLevel=BSL-1&sourceEnvironment=土壤
```

- `functionTag`：功能标签编码或 UUID。
- `temperature`：目标培养温度；匹配温度范围覆盖该值的菌种。
- `ph`：目标 pH，范围为 0–14；匹配 pH 范围覆盖该值的菌种。
- `safetyLevel`：安全等级，精确匹配且不区分大小写。
- `sourceEnvironment`：来源环境，模糊匹配。
- `q`：名称、Slug 或摘要关键词。

多个参数同时提供时使用 AND 联合筛选。

分页和排序参数：

- `limit`：每页数量，默认 20，最大 100。
- `offset`：结果偏移量。
- `sort`：`relevance`、`updated`、`name`、`quality` 或 `oldest`。`relevance` 在有关键词时按拉丁名、中文名、Slug 和别名的相似度排序。

列表响应包含：

```json
{
  "items": [],
  "total": 0,
  "limit": 20,
  "offset": 0
}
```

带关键词或筛选条件的公开搜索会写入 `search_logs`，记录查询、筛选条件和结果数量。

关键词搜索同时匹配菌种 Slug、拉丁名、中文名、摘要以及别名/同义词。

用户端列表默认只返回 `published` 状态的菌种。

## 运营端接口

```text
GET    /api/admin/species
GET    /api/admin/species?status=draft
POST   /api/admin/species
GET    /api/admin/species/{idOrSlug}
PUT    /api/admin/species/{idOrSlug}
DELETE /api/admin/species/{idOrSlug}
DELETE /api/admin/species/{idOrSlug}/hard
```

`DELETE /api/admin/species/{idOrSlug}` 默认归档数据，不物理删除；`/hard` 用于物理删除。

## 创建菌种示例

```bash
curl -X POST http://localhost:8080/api/admin/species \
  -H 'Content-Type: application/json' \
  -d '{
    "slug": "pseudomonas-putida",
    "latinName": "Pseudomonas putida",
    "chineseName": "恶臭假单胞菌",
    "safetyLevel": "BSL-1",
    "isModelOrganism": true,
    "summary": "常用于环境污染物降解和代谢工程研究。",
    "status": "published"
  }'
```

## 功能标签接口

用户端接口：

```text
GET /api/function-tags
GET /api/function-tags/{idOrCode}
```

运营端接口：

```text
GET    /api/admin/function-tags
GET    /api/admin/function-tags?q=促生
POST   /api/admin/function-tags
GET    /api/admin/function-tags/{idOrCode}
PUT    /api/admin/function-tags/{idOrCode}
DELETE /api/admin/function-tags/{idOrCode}
```

创建功能标签示例：

```bash
curl -X POST http://localhost:8080/api/admin/function-tags \
  -H 'Content-Type: application/json' \
  -d '{
    "name": "促生",
    "code": "plant-growth-promotion",
    "description": "促进植物生长，包括促根、促苗、提高养分吸收等。",
    "sortOrder": 10
  }'
```

## 菌种功能关联接口

用户端查看某个菌种的已关联功能：

```text
GET /api/species/{idOrSlug}/functions
```

运营端读取或整体更新关联功能：

```text
GET /api/admin/species/{idOrSlug}/functions
PUT /api/admin/species/{idOrSlug}/functions
```

更新请求示例：

```json
{
  "items": [
    {
      "functionTagId": "功能标签 UUID",
      "description": "促进根系生长",
      "functionStrength": "high",
      "verificationMethod": "盆栽试验",
      "applicableEnvironment": "农田土壤",
      "confidenceScore": 85
    }
  ]
}
```

`PUT` 使用事务整体替换当前菌种的功能关联；传入空数组可以清空关联。

## 菌种别名接口

```text
GET /api/species/{idOrSlug}/aliases
GET /api/admin/species/{idOrSlug}/aliases
PUT /api/admin/species/{idOrSlug}/aliases
```

更新示例：

```json
{
  "items": [
    { "name": "历史拉丁名", "type": "former_name", "source": "文献来源" },
    { "name": "常用中文名", "type": "common_name" }
  ]
}
```

## 培养条件接口

```text
GET /api/species/{idOrSlug}/culture-conditions
GET /api/admin/species/{idOrSlug}/culture-conditions
PUT /api/admin/species/{idOrSlug}/culture-conditions
```

`PUT` 请求使用 `{ "items": [...] }`，每项可包含 `mediumName`、`temperatureMin`、`temperatureMax`、`phMin`、`phMax`、`salinityMin`、`salinityMax`、`oxygenRequirement`、`cultureTime` 和 `notes`。

## 文献证据接口

```text
GET    /api/species/{idOrSlug}/evidences
GET    /api/admin/species/{idOrSlug}/evidences
POST   /api/admin/species/{idOrSlug}/evidences
DELETE /api/admin/species/{idOrSlug}/evidences/{evidenceId}
```

新增证据时同时提交文献标题、作者、期刊、年份、DOI/PMID、来源链接、实验结论、证据等级和证据分。

## 审核发布接口

```text
GET  /api/admin/audits?status=pending
POST /api/admin/audits/species/{idOrSlug}/submit
POST /api/admin/audits/{auditId}/approve
POST /api/admin/audits/{auditId}/reject
```

状态流转为：

```text
draft → pending_review → published
                       ↘ draft（驳回）
```

菌种创建后固定为草稿；编辑已发布菌种会退回草稿。待审核数据不可编辑，只有审核通过接口可以发布。

## CSV / Excel 批量导入

```text
POST /api/admin/imports/species
GET  /api/admin/imports?limit=20
```

上传接口使用 `multipart/form-data`，文件字段名为 `file`，支持 CSV、XLSX 和 XLSM，单次最多 10MB、5000 行。

必需表头为 `slug` 和 `latin_name`，也支持中文表头“标识”和“拉丁名”。可选表头：

```text
chinese_name,aliases,strain_number,source_environment,safety_level,is_model_organism,
summary,function_tags,medium_name,temperature_min,temperature_max,
ph_min,ph_max,oxygen_requirement,culture_time
```

合法数据会直接进入 `pending_review` 并生成审核记录；重复 Slug、缺少必填字段、范围错误或功能标签不存在的数据会作为失败行返回，不影响其他合法行。

## 搜索分析

```text
GET /api/admin/search-analytics?days=30
```

返回搜索次数、不同关键词数、无结果搜索数、热门关键词和无结果关键词。`days` 支持 1–365 天。

## 可解释菌种推荐

```text
POST /api/recommendations
```

请求示例：

```json
{
  "requirement": "寻找适合 30°C、中性环境的土壤生防菌",
  "functionTag": "biocontrol",
  "temperature": 30,
  "ph": 7,
  "safetyLevel": "BSL-1",
  "sourceEnvironment": "土壤",
  "limit": 5
}
```

当前版本为 `rules-v1`：从已发布菌种中按结构化条件召回，结合功能匹配、数据质量、证据数量和证据评分进行排序，并返回推荐理由与生物安全提示。若未传 `functionTag`，会尝试从需求文字中识别已有功能标签。

每次推荐都会写入 `recommendation_records`，保存需求、解析意图、候选结果、模型版本和风险等级。推荐仅用于候选初筛，不替代专家判断和实验验证。

推荐反馈与质量接口：

```text
POST /api/recommendations/{recordId}/feedback
GET  /api/admin/recommendations
```

反馈请求示例：

```json
{
  "feedbackType": "helpful",
  "content": "推荐理由清晰，候选符合预期"
}
```

`feedbackType` 支持 `helpful` 和 `unhelpful`。运营端质量接口返回推荐总量、有帮助/无帮助数量、风险等级、候选结果及单条推荐反馈统计。

## 首页版本管理

- `GET /api/site/stats` 返回已发布菌种数、这些菌种关联的去重功能标签数、有文献来源的证据条数和已发布通路数。字段依次为 `species`、`functions`、`evidences`、`pathways`。
- `GET /api/site` 返回最新发布的首页，未发布时返回 `null`。推荐列表按编辑顺序只保留当前已发布的菌种。
- `GET /api/admin/site` 供运营人员和管理员使用。返回最新编辑内容 `content`、线上版本号 `publishedId`、最近 20 条 `history` 和下一页游标 `nextBefore`。游标为空时已到末页。
- `GET /api/admin/site?before=<nextBefore>` 读取更早的版本列表，`content` 为 `null`。翻页时保留首次加载的编辑内容和版本号。
- `GET /api/admin/site/:id` 载入指定版本供预览，已失效的推荐不会重新出现。重新发布需要另存新版本。
- `POST /api/admin/site` 传入最新版本号 `base`（首次为 0）、`content` 和 `publish`。只有管理员可以发布。版本冲突返回 409。保存时自动移除从基准版本继承且已失效的推荐，响应返回 `id` 和移除数量 `removedFeatured`。新增未发布或不存在的推荐返回 400。

### 升级与回归验证

通过 API 启动执行迁移。084 是 030 起历史导入的前置条件，由迁移程序提前执行。程序只对待执行的旧脚本处理事务边界、缺列及重复别名，校验仍使用原始文件。083 为新版本按内容去重保存图片，已有版本保留原图。部署时先更新 API 再更新管理端。旧版 API 无法还原新版本的独立图片引用，回滚前应备份并协调恢复。

指定 `TEST_DATABASE_URL` 后，`npm run verify` 会额外执行真实数据库回归。连接账号需有创建数据库权限。测试从 template0 创建独立临时库，执行两次迁移并验证首页接口，结束时删除临时库。未提供该变量时跳过此集成测试。CI 已启用。

## V1.1 项目阅读资料

迁移 085 新增私有资料表和公开来源视图，086 为项目增加 `reading` 类型。此类型只需填写项目名，服务端用项目名作为目标内容。既有项目类型保留。

以下接口需要登录，仅允许修改本人草稿。资料夹记录个人阅读进度，不产生公开科学关联。

| 方法及路径 | 用途 |
| --- | --- |
| GET /api/me/reading/source/:kind/:id | 核对公开资料标题 |
| GET /api/me/reading | 列出本人各项目的可见资料和笔记 |
| POST /api/me/reading/:projectId | 提交 kind 和 targetId。kind 可选 species、evidence 或 pathway。重复或不可添加时返回 409 |
| PATCH /api/me/reading/:id | 更新 note，最多 4000 字，可清空 |
| DELETE /api/me/reading/:id | 移除一条资料及其笔记 |

资料下架后不再展示。删除原条目或项目会级联移除对应资料和笔记。升级前先备份并在独立数据库验证恢复。回滚应用时保留新增表和已保存的阅读项目。

### 公开检索的文献筛选

`GET /api/search` 支持 `papers=with`（有关联文献）、`papers=without`（本站暂无关联文献，包含仅有分类资料的条目）或 `papers=taxonomy`（仅有分类资料）。省略时包含全部条目。可用 `paperQuery` 按标题、作者、期刊、年份、DOI 或 PMID 做不区分大小写的子串匹配，支持 DOI 链接。关键词最多 500 字，与 `without`、`taxonomy` 互斥。筛选在分页前生效。

`sort=papers` 按每个条目的全部关联文献数降序排列。`paperCount` 按文献记录 ID 去重，同一条文献的多条证据只计一次。数量不代表证据质量。详情页可将当前筛选出的引用导出为 RIS。

在仓库根目录运行 `psql -X "$DATABASE_URL" -v ON_ERROR_STOP=1 -f scripts/catalog-quality.sql` 可只读统计已发布条目的文献覆盖率及缺少标题、年份或来源标识的文献记录数。


迁移 `089_catalog_sources.sql` 创建只读查询用的视图，不改动原始记录。期刊名为 NCBI Taxonomy 或指向 NCBI Taxonomy 路径的来源计入 `taxonomyCount`，详情返回 `isTaxonomy`。这类记录不参与文献关键词匹配、文献数量、首页文献证据数、缺年份统计或 RIS 导出。其他来源按文献记录统计，尚未逐篇核实。管理端「文献证据」中的文献待办仅列已发布条目，每页 50 条。

### 作者端文献审核

迁移 `090_evidence_review.sql` 将新增文献的待审内容保存在审核记录中。既有文献不回填审核状态。部署时同步更新 API 与管理端。

- `POST /api/admin/species/:id/evidences` 由运营或管理员提交，返回 HTTP 202 和 `auditId`、`status=pending`。支持 DOI 编号、doi 前缀和 doi.org 链接。提交时在本地校验格式。
- `GET /api/admin/species/:id/evidence-submissions` 返回该条目最近 20 次提交及审核意见。
- 专家或管理员通过原有 `/api/admin/audits` 队列核对文献。驳回须填写原因。通过时在同一事务中复查标识、写入证据和更新审核状态。公开页面仍只展示已发布条目的证据。
- 同一条目、文献、功能标签和结论重复提交，或现有记录发生书目冲突时，返回 HTTP 409。复用已有文献不会覆盖共享书目信息。通过其他导入流程写入的数据不在该提交审核流程内。

书目信息完整度只表示标题、来源、作者、期刊和年份的填写情况。NCBI 分类资料仅检查标题和来源。完整度不参与证据评分。

### DOI 书目补全

作者端在输入有效 DOI 或 doi.org 来源链接并停顿 650 毫秒后调用 `GET /api/admin/literature/lookup?doi=...`。后端仅向 Crossref 发送 DOI，限制 8 秒超时并校验返回编号。界面只自动填入未编辑的标题、作者、期刊和年份，年份依次取 published、issued、published-online、published-print。切换 DOI 会清除旧自动值，手动修改的内容会保留。查询不写库，未收录、限流及服务异常时可手填或重试。

在 apps/api 运行 `TEST_CROSSREF=1 go test -count=1 ./internal/evidence` 可额外验证真实请求。

### 作者端批量导入和摘要

「文献证据」支持每批最多 30 个 DOI 或 PDF，单个文件上限 25 MB。作者端在浏览器内解析有文字层的 PDF 前两页，尝试提取首个 DOI 及摘要。原文件不上传，选择填入后按 DOI 查询书目。批量粘贴 DOI 时逐条查询，按编号去重。队列仅存于本页，切换菜单或刷新会清空。

作者可编辑中文摘要，英文原文供核对。请检查自动摘录边界、论文编号和摘要内容。摘要最多 4000 字，随单条证据送审。审核通过后同一文献的所有关联条目共用摘要。已有不同摘要时保留原记录并提示冲突。

### 模型翻译与中文摘要草稿

作者端「文献证据」的「英文翻译与中文摘要生成」支持粘贴原文或使用本机提取的 PDF 摘要。点击处理后，`POST /api/admin/literature/abstract` 接收 `mode`（`translate` 或 `summarize`）和 `text`（1 至 6000 字）。仅运营和管理员可发起，使用独立限流计数，额度沿用推荐接口设置。请求会将原文发给配置的服务，使用前请确认有权发送该内容。接口不写库。作者核对并采用草稿后仍须提交审核。

在 API 服务的环境里配置以下变量并重启。Docker Compose 部署需要重新创建 API 容器。

- `ABSTRACT_API_URL` 填兼容 Chat Completions 的完整 HTTPS 地址，包含路径。可信本地无密钥服务可使用 HTTP。
- `ABSTRACT_MODEL` 填服务提供的模型标识。
- `ABSTRACT_API_KEY` 仅在后端设置，服务不要求鉴权时留空。

未配置地址或模型时返回 503，仍可手动录入。模型请求超时为 24 秒，返回超过 4000 字、截断或缺少中文的内容时提示重试。切换 DOI 或条目会清空临时草稿。
