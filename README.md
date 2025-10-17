# 纸条作文AI（iOS）

> **🚀 项目文档体系已更新！**  
> 详细文档请查看 [docs/](./docs/) 目录

---

## 快速导航

- [快速开始](#快速开始)
- [项目简介](#项目简介)
- [架构总览](#架构总览)
- [版本路线图](#版本路线图)
- [开发文档](#开发文档)

---

## 快速开始

### 环境要求

- **后端开发**：Node.js >= 18.0, PostgreSQL >= 14, Redis >= 7.0, Docker & Docker Compose
- **iOS 开发**：macOS 12.0+, Xcode 14.0+, iOS 14.0+

### 一键启动（推荐）

```bash
# 1. 克隆项目（如果还没有）
git clone <repository-url>
cd 纸条AI练笔

# 2. 验证项目结构
./scripts/verify-setup.sh

# 3. 启动后端服务（Docker）
docker-compose up -d

# 4. 检查服务状态
curl http://localhost:3000/health
```

### 后端开发

```bash
cd backend

# 安装依赖
npm install

# 配置环境变量
cp .env.example .env
# 编辑 .env 文件，配置数据库连接等信息

# 生成 Prisma Client
npm run prisma:generate

# 执行数据库迁移
npm run prisma:migrate

# 启动开发服务器
npm run dev
```

后端服务将在 http://localhost:3000 启动

**API 文档**: http://localhost:3000/api/docs

### iOS 开发

详细的 iOS 项目创建和开发指南请查看：
- [ios/README.md](./ios/README.md) - iOS 项目创建指南
- [ios/DEVELOPMENT.md](./ios/DEVELOPMENT.md) - 开发规范和最佳实践
- [ios/PROJECT_STRUCTURE.md](./ios/PROJECT_STRUCTURE.md) - 项目结构详解

---

## 项目简介

K12 学生的智能作文训练应用。围绕"名句学习 → 渐进式选择 → AI 文段生成与评分 → 回忆练习 → 游戏化成长 → 用户中心复盘"的闭环，系统提升名句运用与写作能力。

- **目标用户**：小学/初中/高中
- **价值主张**：智能适配、渐进式学习、游戏化激励、高质量 AI 指导、离线可用

### 范围与非目标

- **范围**：iOS 原生（Swift 5+/SwiftUI/MVVM），前后端分离；AI 服务通过后端代理调用
- **后端 RAG 能力**：基于自有 1.5 万篇中文作文语料（V1.0 可选，可降级）
- **非目标**（至少 1.0 阶段）：Web/SSR/SSG、PWA、Android/桌面端

### 核心功能

- **游客模式与年级设置**：1.0 支持游客模式（无需登录），首次启动设置年级；邮箱登录为可选功能（P1），登录后同步本地数据；2.0 扩展手机号/微信
- **名句库**：主题/难度/热度筛选、列表与详情
- **渐进式选择引擎**：≥3 轮（首轮 3 项，随后 2-4 项）；AI 智能推荐
- **AI 文段生成与评分**：按年级字数区间，四维度评分（思想深刻/表达准确/内容充实/结构完整）
- **回忆练习**：5-10 单元、4 档质量分层（1.0/0.75/0.5/0.25）
- **游戏化**：1.0 最小集（经验值/等级/升级提示）；2.0 任务/等级；3.0 称号/排行榜
- **用户中心**：学习日历/智能规划/设置/数据管理

---

## 架构总览

### 客户端架构

- **分层**：SwiftUI（View）/ MVVM（ViewModel）/ Services（网络、存储、AI、业务）
- **服务层**：AuthService、QuoteService、SelectionEngine、AIService、PracticeService、GamificationService、UserProfileService
- **存储**：Core Data（1.0 本地）+ iCloud（2.0 同步）+ Keychain（令牌）+ UserDefaults（偏好）
- **网络与安全**：URLSession + JWT + SSL Pinning（可选）+ ATS；AI 统一走后端代理
- **观测**：MetricKit + Crashlytics / Sentry、行为埋点（Firebase/GA4 可选）

### 后端架构

- **技术栈**：Node.js 18+ / Express / NestJS（推荐）
- **数据库**：PostgreSQL 14+ / Prisma ORM
- **缓存**：Redis 7+
- **AI 服务**：DeepSeek v3.2（后端代理）+ RAG（可选）
- **向量检索**：pgvector（起步）/ Milvus（可选）

### RAG 数据与推理链路（V1.0 可选）

- **语料治理**：中文断句/去重/脱敏/标签抽取，数据版本化
- **嵌入服务**：中文语义嵌入（批处理+增量），不出境部署
- **向量库**：pgvector（建议起步）；topK 可配置（默认 5）
- **生成器**：DeepSeek v3.2 经后端代理
- **内容审核**：前后置混合，阈值可调
- **性能预算**：检索 ≤ 200ms、生成 ≤ 4500ms、端到端 ≤ 5000ms（p95）
- **降级方案**：RAG 延期时直接调用生成模型（通过 Feature Flag 切换）

### 模块与目录约定

```
iOS/
├── App.swift                   # 应用入口
├── Features/                   # 功能模块
│   ├── Auth/                   # 认证
│   ├── Quote/                  # 名句库
│   ├── Selection/              # 选择引擎
│   ├── Generation/             # AI 生成
│   ├── Practice/               # 回忆练习
│   ├── Gamification/           # 游戏化
│   └── Profile/                # 用户中心
├── Core/                       # 核心基础
│   ├── Network/                # 网络层
│   ├── Storage/                # 存储层
│   ├── Extensions/             # 扩展
│   └── Utils/                  # 工具函数
├── Services/                   # 业务服务
├── Models/                     # 数据模型
└── Components/                 # 可复用组件

Backend/
├── src/
│   ├── controllers/            # 路由处理
│   ├── services/               # 业务逻辑
│   ├── models/                 # Prisma 模型
│   ├── middleware/             # 中间件
│   ├── utils/                  # 工具函数
│   └── openapi/                # OpenAPI 规范
├── tests/
│   ├── unit/                   # 单元测试
│   ├── integration/            # 集成测试
│   └── contract/               # 契约测试
└── prisma/
    ├── schema.prisma           # 数据模型定义
    └── migrations/             # 数据库迁移
```

**原则**：单一职责、可测试、View 与业务解耦、最小可依赖

---

## 领域模型总览

完整数据模型定义请查看：[docs/DATA_MODELS.md](./docs/DATA_MODELS.md)

### 核心实体（摘要）

- **User**：id、邮箱、昵称、年级、等级/经验、创建/登录时间
- **Quote**：id、内容、作者、主题、难度、背景、热度、年级层级
- **LearningPath**：id、quoteId、userId、selections[]、状态
- **GeneratedParagraph**：内容、字数、评分（overall + 四维度）、建议、traceId
- **PracticeSession**：拆分单元（原文片段 + 4 质量选项）、成绩（准确/质量/速度/综合）

### 年级与字数映射

| 年级 | 枚举值 | 字数范围 |
|------|--------|----------|
| 小学 | PRIMARY | 80-120 |
| 初中 | JUNIOR | 120-180 |
| 高中 | SENIOR | 180-250 |

### 评分分档

| 等级 | 枚举值 | 分数范围 |
|------|--------|----------|
| 优秀 | EXCELLENT | ≥85 |
| 良好 | GOOD | 70-84 |
| 及格 | PASS | 60-69 |
| 待提升 | POOR | <60 |

---

## API 契约原则

完整 API 规范请查看：[docs/API_SPECS/openapi.yaml](./docs/API_SPECS/openapi.yaml)（待创建）

### 基本原则

- **风格**：REST `/v1`；OpenAPI 3.0 文档
- **幂等**：生成类接口使用幂等键（`Idempotency-Key` 头）
- **超时/重试**：指数退避+抖动，最多 2-3 次
- **安全**：JWT（短效）+ Refresh Token（可轮换）；所有 AI 调用经后端代理并审核

### RAG 扩展字段（V1.0 可选）

**请求体扩展**：
- `retrievalConfig { topK:Int=5, rerank:Bool=false }`
- `clientInfo { appVersion, platform, grade }`

**响应体扩展**：
- `traceId:String`：用于追踪与反馈
- `retrievalUsed:Bool`：是否使用了 RAG（端侧不展示引用，仅埋点）

### 新增错误码

- `RETRIEVAL_FAILED`：检索服务失败
- `INDEX_UNAVAILABLE`：索引不可用/构建中
- `DATA_RESIDENCY_VIOLATION`：数据出境限制违规

---

## 非功能与 SLO

完整性能指标请查看：[docs/PERFORMANCE_BASELINE.md](./docs/PERFORMANCE_BASELINE.md)

### 性能目标

| 指标 | 目标 |
|------|------|
| 冷启动时间 | < 3s |
| 页面切换 | < 300ms |
| AI 生成（p95） | < 5s |
| AI 生成（p99） | < 8s |
| 列表滑动帧率 | 60fps |
| Crash-free 率 | > 99.5% |

### RAG 相关 SLO

| 指标 | 目标 |
|------|------|
| 检索延迟（p95） | ≤ 200ms |
| 端到端生成（p95） | ≤ 5000ms |
| 索引构建 | T+1 完成 |
| 增量更新延迟 | ≤ 10 分钟 |
| 检索可用性 | ≥ 99.9% |

---

## 安全与合规

### 安全措施

- **首次隐私协议**：阻断式模态弹窗，必须同意才能继续
- **敏感数据存储**：Keychain 存储 Token，Keychain + Core Data 加密存储用户数据
- **SSL Pinning**：灰度启用（可通过 Feature Flag 控制）
- **越狱检测**：谨慎启用（避免误杀）
- **日志脱敏**：所有日志不包含 PII（个人身份信息）
- **数据导出与注销**：用户可导出个人数据并申请账户注销

### 合规要求（V1.0 暂时忽略，后续可选任务处理）

- **未成年人保护**：年龄验证、使用时长限制、家长控制
- **内容审核**：前后置混合审核，阈值可调
- **数据不出境**：训练与索引部署在指定地域，禁止跨境传输
- **可删除联动**：语料删除需触发训练样本与向量索引同步清理

---

## 离线与数据一致性

### V1.0（本地持久化）

- **缓存内容**：名句库、已生成文段、练习记录
- **本地配额**：~200MB，LRU 逐出策略
- **存储方案**：Core Data

### V2.0（云同步）

- **iCloud 同步**：跨设备同步用户数据
- **冲突策略**：Last-Write-Wins / CRDT（待定）
- **迁移策略**：跨设备迁移、版本升级迁移

---

## 观测与埋点

完整埋点字典请查看：[DEV_PLAN.md](./DEV_PLAN.md#事件埋点字典草案)

### 关键事件

- **认证**：`auth_send_code_request`、`auth_login_success`
- **名句**：`quote_list_view`、`quote_select`
- **选择**：`selection_round_start`、`selection_option_select`
- **生成**：`ai_generate_start`、`ai_generate_success`、`ai_generate_failure`
- **练习**：`practice_start`、`practice_submit`
- **游戏化**：`gamification_exp_gain`、`gamification_level_up`

### RAG 事件（V1.0 可选）

- `ai_retrieval_invoke`：traceId、topK、latencyMs
- `ai_retrieval_failure`：traceId、errorClass
- `ai_generate_feedback_submit`：score|upDown、traceId、grade、quoteId

### 告警规则

- 崩溃率 > 1%
- AI 生成错误率 > 3%
- AI 生成 p95 > 5s

---

## 环境与运行

### 开发工具链

- **iOS**：Xcode 14.0+、iOS 14.0+ 模拟器/真机
- **后端**：Node.js 18+、PostgreSQL 14+、Redis 7+、Docker
- **配置**：`DevConfig.xcconfig`、`Info.plist`

### 多环境配置

| 环境 | API Base URL | 数据库 | 用途 |
|------|--------------|--------|------|
| Dev | http://localhost:3000 | 本地 | 本地开发 |
| Staging | https://staging-api.zhitiao.com | 测试库 | 测试/联调 |
| Prod | https://api.zhitiao.com | 生产库 | 正式发布 |

### TestFlight 灰度

- **灰度策略**：10% → 50% → 100%
- **观测指标**：崩溃率、生成成功率、性能指标
- **回滚条件**：崩溃率 > 1% 或关键功能不可用

---

## 版本路线图

### V1.0（MVP）

**目标**：核心闭环可用，AI 生成质量可接受

**功能范围**：
- 邮箱验证码登录
- 名句基础功能（列表/详情/筛选）
- 渐进式选择引擎
- AI 文段生成 + 基础评分（RAG 可选）
- 回忆练习最小版
- 游戏化最小集（经验值/等级/升级提示）
- 基础内容安全（阈值可调）
- 基础观测与埋点
- Core Data 本地存储
- 生成反馈评价

**非功能**：
- 性能达标（启动 < 3s、生成 p95 < 5s）
- Crash-free > 99.5%
- 测试覆盖率 ≥ 60%

### V2.0（增强）

**功能范围**：
- 练习评分完整化与历史记录
- 任务/等级系统 v1（服务端配置）
- 文段收藏/学习库与分享
- iCloud 同步与冲突策略
- 限流/重试/灰度与回滚完善
- 登录扩展（微信/手机号）
- 内容安全阈值与运营面板对接

### V3.0（完善）

**功能范围**：
- 称号/排行榜与防作弊
- 学习日历与智能规划/提醒
- 多模型路由与 A/B 实验
- 推送通知（APNs）
- 增长与营销（海报分享）

---

## 开发文档

### 核心文档

- [DEV_PLAN.md](./DEV_PLAN.md) - 完整开发计划与任务拆解
- [docs/DATA_MODELS.md](./docs/DATA_MODELS.md) - 数据模型定义
- [docs/DESIGN_SYSTEM.md](./docs/DESIGN_SYSTEM.md) - Design System 文档
- [docs/TESTING_STRATEGY.md](./docs/TESTING_STRATEGY.md) - 测试策略
- [docs/PERFORMANCE_BASELINE.md](./docs/PERFORMANCE_BASELINE.md) - 性能基线
- [docs/CHANGELOG.md](./docs/CHANGELOG.md) - 项目变更日志

### 技术规范

- [docs/AI_INTEGRATION.md](./docs/AI_INTEGRATION.md) - AI 服务接入指南
- [docs/COLLABORATION.md](./docs/COLLABORATION.md) - 团队协作规范
- [docs/SECURITY.md](./docs/SECURITY.md) - 安全与隐私规范
- [docs/COST_ESTIMATION.md](./docs/COST_ESTIMATION.md) - 成本估算与预算

### 后端文档

- [backend/README.md](./backend/README.md) - 后端 API 文档
- [docs/API_SPECS/openapi.yaml](./docs/API_SPECS/openapi.yaml) - OpenAPI 规范（待创建）

### iOS 文档

- [ios/README.md](./ios/README.md) - iOS 项目创建指南
- [ios/DEVELOPMENT.md](./ios/DEVELOPMENT.md) - 开发规范和最佳实践
- [ios/PROJECT_STRUCTURE.md](./ios/PROJECT_STRUCTURE.md) - 项目结构详解

---

## 决策记录与贡献

### 架构决策记录（ADR）

- AI 代理化（所有 AI 请求走后端代理）
- 内容审核策略（前后置混合）
- 评分分档规则（四维度 + 整体分）
- 限流策略（验证码 60s 冷却、生成次数限制）
- RAG 可选化（V1.0 支持降级到直接生成）

### 贡献指南

- **代码规范**：Swift - SwiftLint、JavaScript - ESLint + Prettier
- **提交说明**：遵循 Conventional Commits（feat/fix/docs/style/refactor/test/chore）
- **分支策略**：Trunk-based + Feature Flag（主干开发 + 特性开关）
- **代码审查**：所有 PR 必须经过审查才能合并
- **测试要求**：新增代码覆盖率 ≥ 70%

---

## 变更记录

### 2025-10-11 - 初始项目规划调整

**决策者**：产品/技术负责人

**变更内容**：
1. V1.0 版本使用邮箱验证码登录，手机号/微信后移到 V2.0
2. RAG 能力调整为 V1.0 可选项，支持降级到直接生成
3. 新增 V1-TASK000：Design System 基础建设（前置任务）
4. 前后端任务拆分为 -FE/-BE 子任务，提高并行度
5. 创建统一的数据模型文档（docs/DATA_MODELS.md）
6. 明确游戏化 1.0 最小集范围（经验值/等级/升级提示）
7. 明确测试策略（70% 单元 / 20% 集成 / 10% UI）
8. 合规任务后置到可选任务（未成年人保护、越狱检测等）

**影响范围**：
- 创建新的文档体系（/docs 目录）
- 更新 DEV_PLAN.md 任务列表
- 创建 5 个新文档（DATA_MODELS/DESIGN_SYSTEM/TESTING_STRATEGY/PERFORMANCE_BASELINE/CHANGELOG）

**后续行动**：
- [x] 创建文档体系
- [ ] 开始 TASK000（Design System 基础建设）
- [ ] 前后端团队对齐数据模型
- [ ] 制定详细的 Sprint 计划

详细变更记录请查看：[docs/CHANGELOG.md](./docs/CHANGELOG.md)

---

## 参考资源

### 产品文档

- 纸条作文AI产品需求文档（PRD）
- 纸条作文AI功能规格说明文档

### 技术资源

- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Prisma Documentation](https://www.prisma.io/docs/)
- [Express.js Guide](https://expressjs.com/en/guide/routing.html)
- [OpenAPI Specification](https://swagger.io/specification/)

---

## 许可证

[待定]

---

## 联系方式

- **技术负责人**：[姓名/邮箱]
- **产品负责人**：[姓名/邮箱]
- **GitHub**：[仓库地址]
- **Slack/飞书**：[团队协作频道]

