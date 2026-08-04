# Fungi Wiki 微生物百科

Fungi Wiki 1.0 是一个从微生物百科逐步演进到合成生物设计辅助平台的可交付 MVP。

```text
微生物百科 → 功能菌数据库 → 菌种智能搜索 → AI 菌种推荐 → 合成生物设计辅助平台
```

当前版本已经具备菌种数据维护、功能标签、培养条件、文献证据、多条件搜索和审核发布能力。

## 技术栈

- 用户端：React、TypeScript、Vite
- 运营端：React、TypeScript、Vite
- 后端：Go、Gin、pgx
- 数据库：PostgreSQL 17
- 本地环境：npm workspaces、Docker

## 项目结构

```text
apps/
  web/                 用户前端
  admin/               运营管理端
  api/                 Go API 服务
    cmd/server/        服务入口
    internal/          业务模块
    migrations/        PostgreSQL 脚本
packages/
  ui/                  前端共享组件
  shared/              共享类型与工具
  config/              共享配置
docs/                  产品、架构和开发文档
scripts/               开发和数据库脚本
```

## 已实现功能

- 菌种百科列表和详情
- 2–3 个已发布菌种的功能、培养条件、安全与证据横向对比
- 菌种、功能标签运营管理
- 菌种与功能标签关联
- 菌种别名、历史名称和同义词维护与搜索
- 培养基、温度、pH、盐度和氧需求维护
- 文献来源、实验结论、证据等级和评分维护
- 功能专题库及各专题已发布菌种数量
- 行业应用案例、问题、方案、结果、成熟度和来源维护
- 菌种主数据及别名、功能、培养条件、证据、应用案例变更版本快照
- 草稿、待审核、已发布、已归档状态管理
- 提交审核、审核通过和驳回流程
- 按关键词、功能、温度、pH、安全等级和来源环境联合筛选
- 基于 PostgreSQL trigram 的拼写容错搜索与相关度排序
- 基于真实 embedding 的语义召回及关键词、向量、质量、运营规则混合排序
- 登录用户菌种收藏和搜索历史
- 运营端同义词、召回加权规则和向量索引管理
- 标准化搜索评测集及 Recall@K、MRR 自动评测
- 搜索结果分页、排序、搜索日志和运营端搜索分析
- 基于功能、培养条件、数据质量与文献证据的可解释菌种推荐
- 从自然语言需求中识别功能、温度、pH、安全等级和来源环境
- 推荐零命中时诊断阻断条件并给出放宽建议
- 双功能组合菌多候选配对、培养温度/pH 交集计算、兼容性优先排序和安全提示
- 组合菌需求、候选快照、算法版本和风险等级持久化审计
- 组合菌建议有用性反馈与运营端逐条质量跟踪
- 组合菌候选级共培养实验结果录入与历史追踪（菌种快照、结论、温度、pH、备注）
- 基于历史共培养实验的组合推荐加权、降级排序和验证状态展示
- 推荐结果关联可核验的文献证据链并保存快照
- 菌种数据完整度自动评分，关联数据变更后实时刷新
- 运营端数据质量明细和缺失项补全清单
- 数据质量总览、完整度分布、高频缺失项和低分优先列表
- 推荐有用性反馈与运营端推荐质量看板
- CSV / Excel 批量导入、逐行错误反馈和导入批次记录
- 运营端登录、JWT 会话和运营/专家/管理员角色权限
- 公开接口仅展示已发布数据
- 登录、注册、后台写操作和限流拒绝的独立安全审计及管理员查询

## 环境要求

- Go 1.22 或更高版本
- Node.js 20 或更高版本
- npm 10 或更高版本
- Docker Desktop（含 Compose v2）或其他可用的 Docker daemon + Compose

## 快速启动

安装依赖：

```bash
npm install
```

启动全部开发服务：

```bash
./scripts/dev.sh
```

完整验收环境可通过一个命令启动并自动验证运营录入、专家审核、公开发布和项目关联：

```bash
npm run acceptance
```

详细说明见 [MVP 交付验收](docs/MVP交付验收.md)。

也可以分别启动：

```bash
./scripts/db-up.sh
npm run dev:api
npm run dev:web
npm run dev:admin
```

默认地址：

| 服务 | 地址 |
|---|---|
| 用户端 | http://localhost:5173 |
| 运营端 | http://localhost:5174 |
| API | http://localhost:8080 |
| 健康检查 | http://localhost:8080/healthz |
| 就绪检查 | http://localhost:8080/readyz |
| PostgreSQL | localhost:55432 |

默认数据库连接：

```text
postgres://fungi:fungi@localhost:55432/fungi_wiki?sslmode=disable
```

## Docker 一键部署

完整交付环境包含 PostgreSQL、Go API、用户端和运营端：

```bash
JWT_SECRET='请替换为高强度随机值' \
ADMIN_PASSWORD='请替换管理员密码' \
POSTGRES_PASSWORD='请替换数据库密码' \
docker compose up -d --build
```

查看状态和停止服务：

```bash
docker compose ps
docker compose down
```

PostgreSQL 数据保存在 `postgres_data` volume 中，`docker compose down` 不会删除数据。仅在明确需要清空本地数据时使用 `docker compose down -v`。

### 生产环境部署

生产环境使用不含开发默认密码的独立 Compose 配置。先准备环境变量：

```bash
cp .env.production.example .env.production
```

将 `.env.production` 中的密码、JWT 密钥、管理员账号和正式域名全部替换后启动：

```bash
docker compose --env-file .env.production -f docker-compose.prod.yml up -d --build
docker compose --env-file .env.production -f docker-compose.prod.yml ps
```

生产配置不会将 PostgreSQL 和 API 端口直接暴露到宿主机。用户端默认监听宿主机 `80`，管理端默认监听 `8081`，两者均通过容器内 Nginx 将 `/api/*` 请求转发给 API。公网部署时应在它们前面配置 TLS 反向代理，并限制管理端的网络访问范围。

## 数据库迁移

Go API 启动时会自动按文件名顺序执行 `apps/api/migrations` 下尚未应用的 SQL，无需再手动运行迁移命令。

迁移运行器会：

- 使用数据库 advisory lock 防止多个 API 实例重复迁移。
- 在 `schema_migrations` 表记录文件名、SHA-256 校验值和执行时间。
- 自动识别并兼容迁移运行器加入前已经创建的 001–004 表结构。
- 拒绝执行被修改过的历史迁移文件。

新增结构时应创建新的递增 SQL 文件，例如 `009_next_change.sql`，不要修改已经应用的迁移。

## 数据库备份

本地 PostgreSQL 容器运行时，可生成自带校验的 custom-format 备份：

```bash
./scripts/db-backup.sh
```

备份默认写入不纳入 Git 的 `backups/` 目录。脚本会在完成后调用 `pg_restore --list` 验证归档可读，并仅在校验成功后清理旧备份，默认保留当前数据库最近 14 份。可通过 `POSTGRES_CONTAINER`、`POSTGRES_DB`、`POSTGRES_USER`、`BACKUP_DIR` 和 `BACKUP_KEEP_COUNT` 覆盖默认值；设置 `BACKUP_KEEP_COUNT=0` 可关闭自动清理。恢复属于覆盖性操作，应在独立数据库完成恢复演练后再用于现有环境。

Ubuntu 生产服务器可安装仓库提供的用户级 systemd timer。模板默认仓库位于 `~/fungi-wiki`，每天 02:15 后随机延迟最多 15 分钟执行，关机错过后会在下次启动补跑：

```bash
mkdir -p ~/.config/systemd/user
cp deploy/systemd/fungi-wiki-backup.* ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now fungi-wiki-backup.timer
systemctl --user list-timers fungi-wiki-backup.timer
```

如需在用户退出登录后继续运行，应由服务器管理员执行 `sudo loginctl enable-linger "$USER"`。可用 `systemctl --user start fungi-wiki-backup.service` 手工试跑，并通过 `journalctl --user -u fungi-wiki-backup.service` 查看结果。

可在独立临时数据库中自动执行恢复演练：

```bash
./scripts/db-restore-drill.sh
# 或指定备份
./scripts/db-restore-drill.sh backups/fungi_wiki-YYYYMMDDTHHMMSSZ.dump
```

脚本会比较原库与恢复库的公共表清单和逐表行数，并在成功、失败或中断时删除临时数据库，不覆盖现有数据。

## 运行健康巡检

完整本机环境启动后，可一次检查 PostgreSQL、API、公共数据接口、用户端和管理端：

```bash
./scripts/health-check.sh
```

默认检查 `localhost:8080`、`localhost:5173` 和 `localhost:5174`。远程或自定义环境可通过 `API_URL`、`WEB_URL`、`ADMIN_URL`、`POSTGRES_CONTAINER` 和 `HEALTH_CHECK_TIMEOUT` 覆盖。

本地数据库内置两个已发布示例菌种，并包含用于功能验收的别名、功能标签、培养条件和演示文献。演示 DOI 与链接不是真实科学依据，上线前必须替换或删除 `source = demo-seed` 及 `10.0000/fungi.*.demo` 数据。

## 数据发布流程

```text
运营录入草稿
→ 维护功能、培养条件和文献证据
→ 提交审核
→ 审核通过并发布 / 驳回为草稿
→ 用户端展示已发布数据
```

菌种不能通过普通新增或编辑接口直接发布。编辑已发布菌种后，数据会重新变为草稿。

提交审核和最终批准都会执行发布质量门禁：数据质量至少 60 分，并且安全等级、菌种摘要、功能标签、培养条件和文献证据必须齐全。未通过时接口返回 `422` 及具体缺失项。

运营端“应用与版本”页面用于维护菌种的行业应用案例。菌种主数据、别名、功能关联、培养条件、文献证据或应用案例发生变化时，数据库会自动保存包含全部关联数据的版本快照，便于追踪数据资产演进。用户端功能专题库按功能标签汇总已发布菌种，并可一键进入对应专题筛选。

## 多条件搜索

示例：查询具备生防功能、适宜 30°C 和 pH 7、属于 BSL-1 且来源包含“土壤”的菌种。

```text
GET /api/species?functionTag=biocontrol&temperature=30&ph=7&safetyLevel=BSL-1&sourceEnvironment=土壤
```

多个条件采用 AND 逻辑。温度和 pH 按目标值是否落在培养条件范围内进行匹配。

关键词搜索支持少量拼写误差，并可通过 `sort=relevance` 按 Slug、拉丁名、中文名和别名的相似度排序。

### 语义与混合检索

`GET /api/search` 是用户端默认检索入口。它同时执行关键词/拼写召回、同义词扩展、embedding 余弦语义召回、结构化条件过滤和运营规则加权，默认权重为关键词 45%、向量 40%、数据质量 10%，并叠加命中的召回规则。响应会返回 `semanticEnabled`、`expandedTerms`、`hybridScore` 和匹配原因。

语义检索使用 OpenAI 兼容的 embeddings 协议：

```text
EMBEDDING_API_URL=https://api.openai.com/v1/embeddings
EMBEDDING_API_KEY=...
EMBEDDING_MODEL=text-embedding-3-small
```

也可以连接实现相同协议的腾讯云或本地模型服务。配置后，在运营端“搜索配置”执行“重建向量索引”。若服务暂时不可用，搜索会自动降级到关键词、同义词和规则召回，不中断基础搜索。

用户可注册/登录并通过 `/api/me/favorites` 和 `/api/me/search-history` 跨设备保存菌种收藏及搜索历史。运营端可维护同义词和按查询模式、功能标签、安全等级加权的召回规则。

标准评测集位于 `apps/api/testdata/search-evaluation.json`，运行：

```bash
npm run eval:search
# 发布环境要求语义链路启用：
REQUIRE_SEMANTIC=1 API_URL=https://example.com npm run eval:search
```

评测命令输出逐条排名、Recall@5 和 MRR；默认 Recall@5 低于 0.8 时失败。

## 数据质量评分

每个菌种按 100 分评估资料完整度：基础身份 20 分、来源与安全 20 分、摘要 15 分、别名 5 分、功能关联 15 分、培养条件 10 分、文献证据 15 分。菌种或关联数据变更时由 PostgreSQL 自动重算，运营端将评分标记为“完整”、“待补充”或“不完整”。

## 构建与测试

```bash
npm run test:api
npm run test:admin
npm run test:admin:coverage
npm run test:web
npm run test:web:coverage
npm run build:api
npm run vet:api
npm run build:web
npm run build:admin
npm run verify
npm run release:check
```

`npm run verify` 会执行用户端和运营端覆盖率门禁、前后端构建及 Go 测试，适合提交代码前一次性检查。CI 会将 HTML 报告保存为 `web-coverage` 和 `admin-coverage` 构建产物。

后端 CI 还会启动 PostgreSQL 17，自动执行迁移与管理员初始化，再运行 `scripts/smoke-api.sh` 检查健康接口和公共菌种接口。`scripts/smoke-security-audit.sh` 会进一步验证真实哈希链写入、管理员完整性接口、直接篡改阻断和受控保留期清理。

Go API 配置了请求读写超时，并在收到 `SIGINT` 或 `SIGTERM` 时最多等待 10 秒完成优雅关闭。`/healthz` 用于进程存活检查，`/readyz` 会访问 PostgreSQL，用于判断实例是否可以接收流量。

API 响应包含 `X-Request-ID` 和基础安全响应头；客户端也可以传入合法的 `X-Request-ID` 以关联网关、后端和前端日志。

`CORS_ALLOWED_ORIGINS` 使用逗号分隔允许访问 API 的前端来源；生产环境应填写实际用户端和运营端域名，不建议配置为 `*`。

设置 `APP_ENV=production` 后，API 会在启动阶段强制检查安全配置：`JWT_SECRET` 至少 32 字符、管理员密码至少 12 字符且不能使用开发默认值，CORS 必须填写明确来源。

登录/注册、智能搜索和菌种推荐按客户端 IP 执行固定时间窗限流，默认每分钟分别为 10、120 和 30 次。可通过 `LOGIN_RATE_LIMIT_PER_MINUTE`、`SEARCH_RATE_LIMIT_PER_MINUTE`、`RECOMMENDATION_RATE_LIMIT_PER_MINUTE` 调整；开发环境设为 `0` 可关闭对应限流，生产环境必须大于零。达到上限时 API 返回 `429`、`Retry-After` 和 `X-RateLimit-*` 响应头。单实例内存限流适用于当前部署规模，多副本部署应在网关或 Redis 中建立共享配额。

设置 `METRICS_ENABLED=true` 后，API 在 `/metrics` 输出 Prometheus 文本指标，包括按路由模板、方法和状态码聚合的请求数与耗时、各限流范围的拒绝次数及进程运行时间。默认关闭；生产环境启用时应只允许监控网络访问，不要将该端点直接暴露到公网。

可通过 `docker compose --profile observability up -d` 启动 Prometheus、Alertmanager 和 Grafana，默认分别访问 `http://localhost:9090`、`http://localhost:9093` 和 `http://localhost:3000`。Grafana 会自动加载菌百科 API 总览仪表盘；项目内置 API 不可用、5xx 错误率、平均延迟和持续限流告警，详见生产监控文档。

`TRUSTED_PROXIES` 使用逗号分隔可信反向代理 IP 或 CIDR；只有来自这些代理的转发 IP 头会影响访问日志中的客户端 IP，配置非法时 API 会拒绝启动。

API 访问日志包含 `request_id`、HTTP 方法、路径、状态码、耗时和客户端 IP，可使用响应头中的 Request ID 检索对应请求。

安全事件持久化到 `security_events`，记录事件类型、结果、路由操作、操作者、客户端 IP 和请求 ID。系统不会在安全审计中保存密码、Token 或请求正文；只有管理员可以通过运营端“安全审计”页面查询。

安全事件默认保留 180 天。API 启动时及每 24 小时执行一次过期清理，可通过 `SECURITY_AUDIT_RETENTION_DAYS` 调整；开发环境设为 `0` 可关闭自动清理，生产环境必须配置为大于零。

`security_events` 使用数据库触发器保持追加写入：普通更新和删除会被拒绝，只有 API 保留期任务调用的受控数据库函数能够删除到期数据。

每条安全事件还保存 SHA-256 前序哈希和事件哈希，形成按数据库链序号排列的哈希链。管理员可在运营端执行完整性校验；系统会报告校验数量及首个异常事件。哈希链用于发现意外修改或绕过应用层的数据改写，不替代数据库权限隔离和外部只写审计存储。

API 会在启动时及每 6 小时自动校验哈希链。启用指标后，Prometheus 可读取 `fungi_security_audit_integrity_valid`、校验事件数和最后成功校验时间；链异常会触发 critical 告警，超过 12 小时未成功校验会触发 warning 告警。

管理员安全事件接口支持 `eventType`、`outcome`、`limit` 和 `offset`，运营端使用服务端分页，不会因为日志量增长而一次加载全部事件。

运营端可按当前事件类型和结果筛选导出 UTF-8 CSV，最多导出 10,000 条；超出时响应包含 `X-Export-Truncated: true`。文本字段会中和电子表格公式前缀，降低 CSV 公式注入风险。

每次安全事件导出自身也会生成 `security_export` 审计事件，记录操作者、筛选条件、导出数量、是否截断、客户端 IP 和请求 ID，形成敏感数据访问闭环。

用户端和运营端会在请求发出前生成 `X-Request-ID`，并在接口或网络错误消息中显示该值；即使没有收到后端响应，也能使用请求 ID 检索网关和 API 日志。

GitHub Actions 会在每次 push 和 pull request 时自动执行运营端测试、Go 测试以及三端生产构建，配置位于 `.github/workflows/ci.yml`。

## 相关文档

- [需求规划](docs/需求规划.md)
- [系统分层设计](docs/系统分层设计.md)
- [数据库表结构设计](docs/数据库表结构设计.md)
- [本地开发启动说明](docs/本地开发启动说明.md)
- [Go API 使用说明](apps/api/README.md)
- [MVP 交付验收](docs/MVP交付验收.md)
- [生产监控与告警](docs/生产监控与告警.md)

## 演进路线

1. 完善百科和功能菌结构化数据。
2. 增加搜索排序、分页、同义词和搜索日志。
3. 建设基于证据和规则的菌种推荐。
4. 引入向量检索和可解释 AI 推荐。
5. 扩展到底盘菌、代谢通路和合成生物设计辅助。

当前代码已完成第 1–3 阶段及基于规则和实验反馈的第 4 阶段 MVP。第 5 阶段属于后续产品建设范围，不以未经验证的自动化设计替代专家和实验审核。

第 5 阶段已启动项目空间基础能力：登录用户可以创建、编辑和删除自己的设计草稿，定义目标功能或目标产物，并从已发布模式菌中选择候选底盘。风险等级由后端依据底盘安全等级生成；当前版本只保存研究意图，不输出可直接执行的实验步骤。

代谢通路库首版已经接入：运营端维护通路名称、分类、底物产物、证据摘要及 KEGG/MetaCyc 等外部来源；用户端公开查询已发布通路，登录用户可以把候选通路关联到自己的设计草稿。通路关联仅表示研究候选，不代表可直接执行或已经实验验证。
