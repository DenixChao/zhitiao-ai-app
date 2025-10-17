# 团队协作规范

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：技术团队

---

## 文档说明

本文档定义团队协作的工作流程、分支策略、Code Review 标准、前后端联调流程和沟通机制。

---

## 团队配置

### 最小团队（V1.0）

| 角色 | 人数 | 工作模式 | 职责 |
|------|------|----------|------|
| **iOS 工程师** | 1 | 全职 | iOS 应用开发、UI 实现、客户端测试 |
| **后端工程师** | 1 | 全职 | API 开发、数据库设计、服务部署 |
| **UI/UX 设计师** | 1 | 兼职 | Design System、页面设计（TASK000 时全职） |
| **QA 工程师** | 1 | 兼职 | 测试用例编写、回归测试（TASK014 时全职） |

### 扩展团队（V2.0+）

- **前端工程师**（Web）：1 人（如果需要 Web 版）
- **DevOps 工程师**：1 人（负责 CI/CD、监控、运维）
- **产品经理**：1 人（需求管理、优先级排期）
- **数据工程师**：1 人（RAG 数据治理、向量索引优化）

---

## 分支策略

### Git Flow 模型

```
main (生产环境)
  ↑
  │ merge (发布时)
  │
release/v1.0.0 (预发布)
  ↑
  │ merge (功能完成后)
  │
develop (开发主分支)
  ↑
  │ merge (PR 通过后)
  │
feature/TASK003-email-login (功能分支)
```

### 分支命名规范

| 分支类型 | 命名格式 | 示例 | 说明 |
|----------|----------|------|------|
| 主分支 | `main` | `main` | 生产环境代码，只接受 release 和 hotfix 合并 |
| 开发分支 | `develop` | `develop` | 开发主分支，所有 feature 合并到此 |
| 功能分支 | `feature/TASK编号-描述` | `feature/TASK003-email-login` | 短生命周期（1-3 天） |
| 修复分支 | `fix/TASK编号-描述` | `fix/TASK006-retry-logic` | Bug 修复 |
| 发布分支 | `release/v版本号` | `release/v1.0.0` | 发布准备，只接受 bug 修复 |
| 热修复分支 | `hotfix/描述` | `hotfix/crash-on-launch` | 紧急修复生产问题 |

### 分支生命周期

```
1. 创建功能分支
   git checkout -b feature/TASK003-email-login develop

2. 开发过程中定期同步 develop
   git fetch origin
   git rebase origin/develop

3. 开发完成后提交 PR
   git push origin feature/TASK003-email-login
   # 在 GitHub/GitLab 创建 PR：feature/TASK003-email-login → develop

4. Code Review 通过后合并
   # Squash and merge（推荐）：将多个提交合并为一个
   git checkout develop
   git merge --squash feature/TASK003-email-login
   git commit -m "feat(auth): implement email login (TASK003)"
   git push origin develop

5. 删除功能分支
   git branch -d feature/TASK003-email-login
   git push origin --delete feature/TASK003-email-login
```

### 发布流程

```
1. 创建发布分支（从 develop）
   git checkout -b release/v1.0.0 develop

2. 发布准备（版本号更新、Changelog 更新）
   # 更新 package.json / Info.plist 中的版本号
   # 更新 CHANGELOG.md

3. QA 测试（在 release 分支上）
   # 如果发现 bug，在 release 分支上修复

4. 合并到 main 和 develop
   git checkout main
   git merge --no-ff release/v1.0.0
   git tag -a v1.0.0 -m "Release v1.0.0"
   git push origin main --tags
   
   git checkout develop
   git merge --no-ff release/v1.0.0
   git push origin develop

5. 删除发布分支
   git branch -d release/v1.0.0
```

### 提交信息规范（Conventional Commits）

**格式**：`<type>(<scope>): <subject>`

**类型（type）**：
- `feat`：新功能
- `fix`：Bug 修复
- `docs`：文档更新
- `style`：代码格式（不影响逻辑）
- `refactor`：重构（既不是新功能也不是修复）
- `perf`：性能优化
- `test`：测试相关
- `chore`：构建/工具配置

**示例**：
```
feat(auth): implement email login (TASK003)
fix(generation): handle timeout error in AI service (TASK006)
docs(readme): update API endpoint paths
refactor(quote): extract cache logic to service layer
test(auth): add unit tests for email validator
```

---

## 前后端联调流程（OpenAPI First）

### 1. 契约先行

**流程**：
1. **后端工程师编写 OpenAPI 规范**（YAML）
2. **评审**：前端工程师参与 API 设计评审
3. **生成 Mock 数据**：前端基于 OpenAPI 规范生成 Mock Server
4. **并行开发**：前后端基于契约并行开发
5. **联调**：后端完成后，前端切换到真实接口
6. **契约测试**：后端编写契约测试，确保实现与规范一致

### 2. OpenAPI 规范编写

**文件位置**：`backend/src/openapi/openapi.yaml`

**示例**：
```yaml
openapi: 3.0.0
info:
  title: 纸条作文AI API
  version: 1.0.0
  description: 纸条作文AI后端API规范

servers:
  - url: http://localhost:3000/api/v1
    description: 本地开发
  - url: https://staging-api.zhitiao.com/api/v1
    description: Staging 环境
  - url: https://api.zhitiao.com/api/v1
    description: 生产环境

paths:
  /auth/send-code-email:
    post:
      summary: 发送邮箱验证码
      tags:
        - Authentication
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required:
                - email
              properties:
                email:
                  type: string
                  format: email
                  example: test@example.com
      responses:
        '200':
          description: 发送成功
          content:
            application/json:
              schema:
                type: object
                properties:
                  success:
                    type: boolean
                  cooldownSeconds:
                    type: integer
                    example: 60
        '400':
          description: 参数错误
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error'
        '429':
          description: 请求过于频繁
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/Error'

components:
  schemas:
    Error:
      type: object
      properties:
        code:
          type: string
          example: INVALID_EMAIL
        message:
          type: string
          example: 邮箱格式不正确
        details:
          type: object
```

### 3. Mock Server 生成

**工具选择**：
- **Prism**（推荐）：https://github.com/stoplightio/prism
- **MSW**（Mock Service Worker）：https://mswjs.io/

**使用 Prism**：
```bash
# 安装
npm install -g @stoplight/prism-cli

# 启动 Mock Server
prism mock backend/src/openapi/openapi.yaml --port 3001

# 前端配置 Mock 环境
# iOS: DevConfig.xcconfig
API_BASE_URL = http://localhost:3001/api/v1
```

### 4. 前端使用 Mock 数据

**iOS 示例**：
```swift
// Config.swift
enum Environment {
    case dev
    case staging
    case production
    case mock
}

struct Config {
    static let environment: Environment = {
        #if DEBUG
        return .mock  // 开发时使用 Mock
        #else
        return .production
        #endif
    }()
    
    static var apiBaseURL: String {
        switch environment {
        case .dev:
            return "http://localhost:3000/api/v1"
        case .mock:
            return "http://localhost:3001/api/v1"
        case .staging:
            return "https://staging-api.zhitiao.com/api/v1"
        case .production:
            return "https://api.zhitiao.com/api/v1"
        }
    }
}
```

### 5. 后端提供测试用例（Postman Collection）

**流程**：
1. 后端工程师在 Postman 中创建 Collection
2. 每个端点至少包含 1 个成功用例 + 1 个失败用例
3. 导出 Collection JSON
4. 提交到仓库：`backend/tests/postman/collection.json`
5. 前端工程师导入 Postman，测试真实接口

**Collection 示例**：
```json
{
  "info": {
    "name": "纸条作文AI API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Authentication",
      "item": [
        {
          "name": "发送验证码 - 成功",
          "request": {
            "method": "POST",
            "url": "{{baseUrl}}/auth/send-code-email",
            "body": {
              "mode": "raw",
              "raw": "{\"email\":\"test@example.com\"}"
            }
          }
        },
        {
          "name": "发送验证码 - 无效邮箱",
          "request": {
            "method": "POST",
            "url": "{{baseUrl}}/auth/send-code-email",
            "body": {
              "mode": "raw",
              "raw": "{\"email\":\"invalid-email\"}"
            }
          }
        }
      ]
    }
  ]
}
```

### 6. 联调窗口

**时机**：每个后端任务完成后，立即进行联调

**流程**：
1. 后端工程师在 Slack/钉钉通知："TASK003-BE 已完成，请切换到 Staging 环境测试"
2. 前端工程师切换环境配置
3. 执行完整流程测试
4. 发现问题在 Jira/GitHub Issue 记录
5. 问题修复后重新联调

**联调清单**：
- [ ] 成功路径通过
- [ ] 失败路径（网络错误、参数错误、业务错误）通过
- [ ] 边界条件（空值、超长输入、特殊字符）通过
- [ ] 性能达标（响应时间、并发）

---

## Code Review 标准

### Review 清单

#### 功能正确性
- [ ] 代码实现符合任务需求
- [ ] 边界条件处理正确
- [ ] 错误处理完善

#### 代码质量
- [ ] 命名清晰（变量/函数/类名符合规范）
- [ ] 无重复代码（遵循 DRY 原则）
- [ ] 函数职责单一（单一职责原则）
- [ ] 无过长函数（< 50 行）
- [ ] 无过深嵌套（< 4 层）

#### 测试覆盖
- [ ] 单元测试通过
- [ ] 新增代码覆盖率 ≥ 70%
- [ ] 关键路径有集成测试

#### 性能与安全
- [ ] 无明显性能问题（N+1 查询、内存泄漏）
- [ ] 无安全漏洞（SQL 注入、XSS、敏感信息泄漏）
- [ ] 日志脱敏（不打印 PII）

#### 文档更新
- [ ] API 变更更新 OpenAPI 规范
- [ ] 公共接口添加注释
- [ ] README 更新（如有必要）

#### 代码规范
- [ ] Linter 通过（SwiftLint / ESLint）
- [ ] 格式化正确（Prettier / SwiftFormat）
- [ ] 提交信息符合规范（Conventional Commits）

### 审批规则

**最小审批人数**：
- **小团队（< 5 人）**：至少 1 人 Approve
- **大团队（≥ 5 人）**：至少 2 人 Approve

**审批权限**：
- iOS 代码：iOS 工程师审批
- 后端代码：后端工程师审批
- 跨端代码（API 契约变更）：双方都需审批

**时长 SLA**：
- **首次 Review**：24 小时内完成
- **修改后 Re-review**：4 小时内完成

**Review 流程**：
```
1. 开发者提交 PR
   ├─ 自检：运行 linter、测试
   ├─ 填写 PR 模板（变更描述、测试方法）
   └─ 指定 Reviewer

2. CI 自动检查
   ├─ Linter
   ├─ 单元测试
   └─ 覆盖率检查

3. Reviewer 审查
   ├─ 代码逻辑
   ├─ 测试覆盖
   └─ 留下评论或 Approve

4. 开发者修改（如有评论）
   └─ Push 新提交，触发 Re-review

5. 合并
   ├─ Squash and merge（推荐）
   └─ 删除功能分支
```

### PR 模板

```markdown
## 变更描述
<!-- 简要描述本次变更的内容 -->

## 关联任务
<!-- 关联的 JIRA/GitHub Issue -->
- TASK003: 邮箱验证码登录

## 变更类型
- [ ] 新功能（feat）
- [ ] Bug 修复（fix）
- [ ] 重构（refactor）
- [ ] 文档更新（docs）
- [ ] 其他

## 测试方法
<!-- 描述如何测试本次变更 -->
1. 输入邮箱 test@example.com
2. 点击"发送验证码"
3. 验证收到邮件
4. 输入验证码登录

## 截图/录屏
<!-- 如果是 UI 变更，提供截图或录屏 -->

## 破坏性变更
- [ ] 本次变更包含破坏性变更（API 不兼容、数据库迁移等）
<!-- 如果是，请详细描述 -->

## 检查清单
- [ ] 代码通过 Linter
- [ ] 单元测试通过
- [ ] 新增代码覆盖率 ≥ 70%
- [ ] 文档已更新（如有 API 变更）
- [ ] 已在本地测试完整流程
```

---

## 沟通机制

### 日常沟通工具

| 场景 | 工具 | 频率 |
|------|------|------|
| 即时沟通 | Slack / 钉钉 / 飞书 | 随时 |
| 任务管理 | Jira / GitHub Issues | 每日更新 |
| 代码评审 | GitHub / GitLab PR | 每日检查 |
| 文档协作 | 飞书文档 / Notion | 按需 |
| 视频会议 | Zoom / 腾讯会议 | 每周 |

### 会议机制

#### Daily Standup（每日站会）

**时间**：每天上午 10:00，15 分钟

**参与者**：全体开发团队

**内容**：
1. 昨天完成了什么？
2. 今天计划做什么？
3. 有什么阻碍？

**原则**：
- 简短、高效
- 只说重点
- 阻碍问题会后单独讨论

#### Sprint Planning（迭代规划）

**时间**：每周一上午 10:00，1 小时

**参与者**：全体团队 + 产品经理

**内容**：
1. 回顾上周进度
2. 规划本周任务
3. 确认优先级与依赖
4. 分配任务

#### Sprint Review（迭代回顾）

**时间**：每周五下午 4:00，30 分钟

**参与者**：全体团队

**内容**：
1. Demo 本周完成的功能
2. 讨论遇到的问题
3. 改进建议

### Slack/钉钉频道规划

```
#general - 通用讨论
#dev-ios - iOS 开发讨论
#dev-backend - 后端开发讨论
#qa - 测试相关
#design - 设计讨论
#deploy - 部署通知（CI/CD Bot）
#alerts - 监控告警（自动推送）
#random - 随机闲聊
```

### 问题上报机制

**阻碍问题上报**：
1. 在 Standup 中提出
2. 在 Slack `#general` 频道 @相关人员
3. 紧急问题直接电话/视频沟通

**Bug 上报**：
1. 在 Jira/GitHub Issues 创建 Bug 工单
2. 标注优先级（P0/P1/P2）
3. 指派给责任人
4. 在 Slack 相应频道通知

**优先级定义**：
- **P0（紧急）**：核心功能不可用，阻塞所有开发 → 立即修复
- **P1（严重）**：重要功能受影响，阻塞部分开发 → 24 小时内修复
- **P2（一般）**：边缘问题，不阻塞开发 → 本周内修复
- **P3（轻微）**：优化类问题 → 排期修复

---

## 冲突解决

### 技术决策冲突

**流程**：
1. 在 Slack/会议中提出不同方案
2. 列出各方案的优缺点
3. 投票（如果无法达成一致）
4. 技术负责人拍板
5. 记录决策到 `docs/ADR/` 目录（Architecture Decision Record）

**ADR 模板**：
```markdown
# ADR-001: 选择 NestJS 作为后端框架

## 状态
已批准

## 背景
需要选择后端框架，候选方案有 Express 和 NestJS。

## 决策
选择 NestJS。

## 理由
- 企业级框架，适合中大型项目
- TypeScript 原生支持，类型安全
- 内置依赖注入，测试友好
- 模块化设计，代码组织清晰
- 社区活跃，文档完善

## 后果
- 学习曲线略陡（相比 Express）
- 需要熟悉装饰器、模块化等概念
- 项目结构更规范，但灵活性略低

## 替代方案
- Express：轻量、灵活，但需要自己搭建架构
```

### 工作量预估冲突

**流程**：
1. 双方说明各自预估理由
2. 拆分任务，逐项评估
3. 参考历史数据
4. 折中或加入 Buffer

**预估原则**：
- 宁可高估不要低估
- 加入 20-30% Buffer
- 考虑联调、测试、返工时间

---

## 变更历史

### 2025-10-11 - 初始版本

- 定义团队配置（最小团队 2 全职 + 2 兼职）
- 定义分支策略（main/develop/feature 模型）
- 定义前后端联调流程（OpenAPI First）
- 定义 Code Review 标准（检查清单 + 审批规则）
- 定义沟通机制（会议机制 + 问题上报）
- 定义冲突解决流程（技术决策 ADR + 工作量预估）

---

## 参考资源

- [Git Flow](https://nvie.com/posts/a-successful-git-branching-model/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [OpenAPI Specification](https://swagger.io/specification/)
- [Prism Mock Server](https://meta.stoplight.io/docs/prism/)
- [Architecture Decision Records](https://adr.github.io/)

