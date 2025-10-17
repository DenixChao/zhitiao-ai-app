# 数据模型定义

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：技术团队

---

## 文档说明

### 用途

本文档定义纸条作文AI项目的所有数据实体、字段、类型、约束和关系。

**三方对齐原则**：
- **前端（Swift/Core Data）**：实体定义必须与本文档一致
- **后端（Node.js/Prisma）**：Prisma Schema 必须与本文档一致
- **API（OpenAPI）**：请求/响应模型必须与本文档一致

### 变更流程

1. **提出变更**：在本文档中提交变更建议（通过 PR）
2. **评审通过**：技术负责人审核批准
3. **同步实施**：依次更新 Prisma Schema → 数据库迁移 → Swift Models → API 文档
4. **记录变更**：在文档末尾"变更历史"章节追加记录

### 命名规范

| 层级 | 规范 | 示例 |
|------|------|------|
| 实体名（类/表） | 大驼峰（PascalCase） | `UserProfile`、`LearningPath` |
| 字段名（属性） | 小驼峰（camelCase） | `createdAt`、`wordCount` |
| 枚举值 | 全大写下划线 | `PRIMARY_SCHOOL`、`EXCELLENT` |
| 数据库表名 | 蛇形命名（snake_case） | `user_profiles`、`learning_paths` |
| JSON 键名 | 小驼峰 | `roundIndex`、`selectedLevel` |

---

## 实体定义

### 1. User（用户）

**用途**：存储用户账户信息、年级、游戏化数据

**字段定义**：

| 字段名 | 类型 | 约束 | 默认值 | 说明 |
|--------|------|------|--------|------|
| id | UUID | PRIMARY KEY, NOT NULL | auto | 用户唯一标识 |
| email | String(255) | UNIQUE, NOT NULL | - | 邮箱地址 |
| emailVerified | Boolean | NOT NULL | false | 邮箱是否已验证 |
| nickname | String(50) | NULLABLE | null | 用户昵称（可选） |
| grade | Enum(Grade) | NOT NULL | - | 年级（PRIMARY/JUNIOR/SENIOR） |
| level | Integer | NOT NULL | 1 | 当前等级（1-10） |
| experience | Integer | NOT NULL | 0 | 当前经验值 |
| createdAt | DateTime | NOT NULL | now() | 账户创建时间 |
| lastLoginAt | DateTime | NULLABLE | null | 最近登录时间 |
| updatedAt | DateTime | NOT NULL | now() | 最后更新时间 |

**索引**：
- PRIMARY: `id`
- UNIQUE: `email`
- INDEX: `grade`, `level`

**关系**：
- `learningPaths`: hasMany → LearningPath
- `practiceSessions`: hasMany → PracticeSession（通过 GeneratedParagraph）

**业务规则**：
- 邮箱格式必须符合 RFC 5322 标准
- 等级范围：1-10
- 经验值范围：0 - 999999
- 昵称长度：1-50 字符（可选）

**Swift 模型映射**：
```swift
@Model
class User {
    @Attribute(.unique) var id: UUID
    @Attribute(.unique) var email: String
    var emailVerified: Bool = false
    var nickname: String?
    var grade: Grade
    var level: Int = 1
    var experience: Int = 0
    var createdAt: Date
    var lastLoginAt: Date?
    var updatedAt: Date
    
    @Relationship(deleteRule: .cascade) var learningPaths: [LearningPath]
}
```

**Prisma Schema**：
```prisma
model User {
  id            String   @id @default(uuid())
  email         String   @unique
  emailVerified Boolean  @default(false)
  nickname      String?  @db.VarChar(50)
  grade         Grade
  level         Int      @default(1)
  experience    Int      @default(0)
  createdAt     DateTime @default(now())
  lastLoginAt   DateTime?
  updatedAt     DateTime @updatedAt

  learningPaths LearningPath[]

  @@index([grade])
  @@index([level])
  @@map("users")
}
```

---

### 2. Quote（名句）

**用途**：存储名句内容、元数据、推荐信息

**字段定义**：

| 字段名 | 类型 | 约束 | 默认值 | 说明 |
|--------|------|------|--------|------|
| id | UUID | PRIMARY KEY, NOT NULL | auto | 名句唯一标识 |
| content | String(500) | NOT NULL | - | 名句内容 |
| author | String(100) | NOT NULL | - | 作者 |
| source | String(200) | NULLABLE | null | 出处（书名/作品名） |
| theme | String(50) | NOT NULL | - | 主题（励志/亲情/自然/成长等） |
| difficulty | Enum(Difficulty) | NOT NULL | - | 难度（EASY/MEDIUM/HARD） |
| background | Text | NULLABLE | null | 背景故事（长文本） |
| usageScenario | Text | NULLABLE | null | 运用场景说明 |
| hotScore | Integer | NOT NULL | 0 | 热度分数（用于排序） |
| gradeLevel | Enum(Grade) | NOT NULL | - | 推荐年级 |
| tags | String[] | NOT NULL | [] | 标签数组（用于搜索） |
| isActive | Boolean | NOT NULL | true | 是否启用 |
| createdAt | DateTime | NOT NULL | now() | 创建时间 |
| updatedAt | DateTime | NOT NULL | now() | 最后更新时间 |

**索引**：
- PRIMARY: `id`
- INDEX: `theme`, `difficulty`, `gradeLevel`, `hotScore`
- FULLTEXT: `content`, `author`（用于搜索）

**关系**：
- `learningPaths`: hasMany → LearningPath

**业务规则**：
- 内容长度：10-500 字符
- 作者长度：1-100 字符
- 主题枚举值：励志、亲情、友情、自然、成长、历史、爱国、读书、理想、坚持
- 热度分数范围：0-999999
- 标签数量：0-10 个

**Swift 模型映射**：
```swift
@Model
class Quote {
    @Attribute(.unique) var id: UUID
    var content: String
    var author: String
    var source: String?
    var theme: String
    var difficulty: Difficulty
    var background: String?
    var usageScenario: String?
    var hotScore: Int = 0
    var gradeLevel: Grade
    var tags: [String] = []
    var isActive: Bool = true
    var createdAt: Date
    var updatedAt: Date
    
    @Relationship var learningPaths: [LearningPath]
}
```

**Prisma Schema**：
```prisma
model Quote {
  id             String     @id @default(uuid())
  content        String     @db.VarChar(500)
  author         String     @db.VarChar(100)
  source         String?    @db.VarChar(200)
  theme          String     @db.VarChar(50)
  difficulty     Difficulty
  background     String?    @db.Text
  usageScenario  String?    @db.Text
  hotScore       Int        @default(0)
  gradeLevel     Grade
  tags           String[]
  isActive       Boolean    @default(true)
  createdAt      DateTime   @default(now())
  updatedAt      DateTime   @updatedAt

  learningPaths  LearningPath[]

  @@index([theme])
  @@index([difficulty])
  @@index([gradeLevel])
  @@index([hotScore])
  @@fulltext([content, author])
  @@map("quotes")
}
```

---

### 3. LearningPath（学习路径）

**用途**：记录用户对某个名句的学习过程（选择历史）

**字段定义**：

| 字段名 | 类型 | 约束 | 默认值 | 说明 |
|--------|------|------|--------|------|
| id | UUID | PRIMARY KEY, NOT NULL | auto | 路径唯一标识 |
| userId | UUID | FOREIGN KEY, NOT NULL | - | 用户ID（→ User.id） |
| quoteId | UUID | FOREIGN KEY, NOT NULL | - | 名句ID（→ Quote.id） |
| selections | JSON | NOT NULL | [] | 选择历史（数组，见下方结构） |
| status | Enum(PathStatus) | NOT NULL | IN_PROGRESS | 状态（IN_PROGRESS/COMPLETED） |
| createdAt | DateTime | NOT NULL | now() | 开始时间 |
| completedAt | DateTime | NULLABLE | null | 完成时间 |
| updatedAt | DateTime | NOT NULL | now() | 最后更新时间 |

**索引**：
- PRIMARY: `id`
- INDEX: `userId`, `quoteId`, `status`
- UNIQUE: `(userId, quoteId)` - 同一用户对同一名句只能有一条进行中的路径

**关系**：
- `user`: belongsTo → User
- `quote`: belongsTo → Quote
- `generatedParagraphs`: hasMany → GeneratedParagraph

**业务规则**：
- selections 最少 3 轮（首轮 3 项，后续 2-4 项）
- status 为 COMPLETED 时，completedAt 必须有值
- 同一用户对同一名句只能有一条 IN_PROGRESS 路径

**selections JSON 结构**：
```json
[
  {
    "roundIndex": 1,
    "dimension": "情感基调",
    "selectedLevel": "积极向上",
    "options": ["积极向上", "深沉内敛", "激昂热烈"]
  },
  {
    "roundIndex": 2,
    "dimension": "写作角度",
    "selectedLevel": "第一人称",
    "options": ["第一人称", "第三人称"]
  },
  {
    "roundIndex": 3,
    "dimension": "表达风格",
    "selectedLevel": "细腻描写",
    "options": ["细腻描写", "简洁有力", "华丽辞藻", "朴实无华"]
  }
]
```

**Swift 模型映射**：
```swift
struct Selection: Codable {
    let roundIndex: Int
    let dimension: String
    let selectedLevel: String
    let options: [String]
}

@Model
class LearningPath {
    @Attribute(.unique) var id: UUID
    var userId: UUID
    var quoteId: UUID
    @Attribute(.transformable) var selections: [Selection] = []
    var status: PathStatus = .inProgress
    var createdAt: Date
    var completedAt: Date?
    var updatedAt: Date
    
    @Relationship var user: User?
    @Relationship var quote: Quote?
    @Relationship(deleteRule: .cascade) var generatedParagraphs: [GeneratedParagraph]
}
```

**Prisma Schema**：
```prisma
model LearningPath {
  id                  String              @id @default(uuid())
  userId              String
  quoteId             String
  selections          Json
  status              PathStatus          @default(IN_PROGRESS)
  createdAt           DateTime            @default(now())
  completedAt         DateTime?
  updatedAt           DateTime            @updatedAt

  user                User                @relation(fields: [userId], references: [id], onDelete: Cascade)
  quote               Quote               @relation(fields: [quoteId], references: [id], onDelete: Cascade)
  generatedParagraphs GeneratedParagraph[]

  @@unique([userId, quoteId])
  @@index([userId])
  @@index([quoteId])
  @@index([status])
  @@map("learning_paths")
}
```

---

### 4. GeneratedParagraph（生成文段）

**用途**：存储 AI 生成的文段及评分结果

**字段定义**：

| 字段名 | 类型 | 约束 | 默认值 | 说明 |
|--------|------|------|--------|------|
| id | UUID | PRIMARY KEY, NOT NULL | auto | 文段唯一标识 |
| learningPathId | UUID | FOREIGN KEY, NOT NULL | - | 学习路径ID（→ LearningPath.id） |
| content | Text | NOT NULL | - | 文段内容 |
| wordCount | Integer | NOT NULL | - | 字数统计 |
| overallScore | Integer | NOT NULL | - | 总分（0-100） |
| scoreLevel | Enum(ScoreLevel) | NOT NULL | - | 等级（EXCELLENT/GOOD/PASS/POOR） |
| dimensions | JSON | NOT NULL | - | 四维度分数（见下方结构） |
| suggestions | JSON | NOT NULL | [] | 改进建议（字符串数组） |
| regenerateCount | Integer | NOT NULL | 0 | 重生次数（第几次生成） |
| traceId | String(64) | NULLABLE | null | RAG 追踪ID（用于反馈） |
| retrievalUsed | Boolean | NOT NULL | false | 是否使用了 RAG 检索 |
| generatedAt | DateTime | NOT NULL | now() | 生成时间 |
| updatedAt | DateTime | NOT NULL | now() | 最后更新时间 |

**索引**：
- PRIMARY: `id`
- INDEX: `learningPathId`, `scoreLevel`, `generatedAt`

**关系**：
- `learningPath`: belongsTo → LearningPath
- `practiceSessions`: hasMany → PracticeSession

**业务规则**：
- 字数范围：80-250（根据年级）
- 总分范围：0-100
- 分档规则：≥85 优秀，70-84 良好，60-69 及格，<60 待提升
- 重生次数上限：每个 learningPath 每日最多 3 次
- suggestions 长度：0-5 条

**dimensions JSON 结构**：
```json
{
  "ideaDepth": 23,              // 思想深刻 (0-25)
  "expressionAccuracy": 22,     // 表达准确 (0-25)
  "contentRichness": 24,        // 内容充实 (0-25)
  "structureCompleteness": 21   // 结构完整 (0-25)
}
```

**suggestions JSON 结构**：
```json
[
  "可以进一步深化对名句的理解",
  "注意段落之间的逻辑衔接",
  "结尾可以更加点题"
]
```

**Swift 模型映射**：
```swift
struct Dimensions: Codable {
    let ideaDepth: Int
    let expressionAccuracy: Int
    let contentRichness: Int
    let structureCompleteness: Int
}

@Model
class GeneratedParagraph {
    @Attribute(.unique) var id: UUID
    var learningPathId: UUID
    var content: String
    var wordCount: Int
    var overallScore: Int
    var scoreLevel: ScoreLevel
    @Attribute(.transformable) var dimensions: Dimensions
    @Attribute(.transformable) var suggestions: [String] = []
    var regenerateCount: Int = 0
    var traceId: String?
    var retrievalUsed: Bool = false
    var generatedAt: Date
    var updatedAt: Date
    
    @Relationship var learningPath: LearningPath?
    @Relationship(deleteRule: .cascade) var practiceSessions: [PracticeSession]
}
```

**Prisma Schema**：
```prisma
model GeneratedParagraph {
  id                String            @id @default(uuid())
  learningPathId    String
  content           String            @db.Text
  wordCount         Int
  overallScore      Int
  scoreLevel        ScoreLevel
  dimensions        Json
  suggestions       Json
  regenerateCount   Int               @default(0)
  traceId           String?           @db.VarChar(64)
  retrievalUsed     Boolean           @default(false)
  generatedAt       DateTime          @default(now())
  updatedAt         DateTime          @updatedAt

  learningPath      LearningPath      @relation(fields: [learningPathId], references: [id], onDelete: Cascade)
  practiceSessions  PracticeSession[]

  @@index([learningPathId])
  @@index([scoreLevel])
  @@index([generatedAt])
  @@map("generated_paragraphs")
}
```

---

### 5. PracticeSession（练习会话）

**用途**：记录用户对生成文段的回忆练习结果

**字段定义**：

| 字段名 | 类型 | 约束 | 默认值 | 说明 |
|--------|------|------|--------|------|
| id | UUID | PRIMARY KEY, NOT NULL | auto | 会话唯一标识 |
| userId | UUID | FOREIGN KEY, NOT NULL | - | 用户ID（→ User.id） |
| paragraphId | UUID | FOREIGN KEY, NOT NULL | - | 文段ID（→ GeneratedParagraph.id） |
| units | JSON | NOT NULL | [] | 练习单元（数组，见下方结构） |
| answers | JSON | NOT NULL | [] | 用户答案（数组，见下方结构） |
| accuracyScore | Float | NOT NULL | 0.0 | 准确率（0.0-1.0） |
| qualityScore | Float | NOT NULL | 0.0 | 质量分（0.0-1.0） |
| speedScore | Float | NOT NULL | 0.0 | 速度分（0.0-1.0） |
| overallScore | Float | NOT NULL | 0.0 | 综合分（0.0-1.0） |
| status | Enum(SessionStatus) | NOT NULL | IN_PROGRESS | 状态（IN_PROGRESS/COMPLETED/PAUSED） |
| startedAt | DateTime | NOT NULL | now() | 开始时间 |
| completedAt | DateTime | NULLABLE | null | 完成时间 |
| updatedAt | DateTime | NOT NULL | now() | 最后更新时间 |

**索引**：
- PRIMARY: `id`
- INDEX: `userId`, `paragraphId`, `status`, `startedAt`

**关系**：
- `user`: belongsTo → User
- `paragraph`: belongsTo → GeneratedParagraph

**业务规则**：
- units 数量：5-10 个
- 每个 unit 有 4 个质量选项（1.0/0.75/0.5/0.25）
- 分数范围：0.0-1.0
- status 为 COMPLETED 时，completedAt 必须有值

**units JSON 结构**：
```json
[
  {
    "unitIndex": 1,
    "originalText": "运用这句名言，我想到了...",
    "options": [
      { "quality": 1.0, "text": "完美回忆" },
      { "quality": 0.75, "text": "较好回忆" },
      { "quality": 0.5, "text": "部分回忆" },
      { "quality": 0.25, "text": "模糊回忆" }
    ]
  }
]
```

**answers JSON 结构**：
```json
[
  {
    "unitIndex": 1,
    "selectedQuality": 0.75,
    "timeSpentSeconds": 12
  }
]
```

**Swift 模型映射**：
```swift
struct PracticeUnit: Codable {
    let unitIndex: Int
    let originalText: String
    let options: [QualityOption]
}

struct QualityOption: Codable {
    let quality: Double
    let text: String
}

struct Answer: Codable {
    let unitIndex: Int
    let selectedQuality: Double
    let timeSpentSeconds: Int
}

@Model
class PracticeSession {
    @Attribute(.unique) var id: UUID
    var userId: UUID
    var paragraphId: UUID
    @Attribute(.transformable) var units: [PracticeUnit] = []
    @Attribute(.transformable) var answers: [Answer] = []
    var accuracyScore: Double = 0.0
    var qualityScore: Double = 0.0
    var speedScore: Double = 0.0
    var overallScore: Double = 0.0
    var status: SessionStatus = .inProgress
    var startedAt: Date
    var completedAt: Date?
    var updatedAt: Date
    
    @Relationship var user: User?
    @Relationship var paragraph: GeneratedParagraph?
}
```

**Prisma Schema**：
```prisma
model PracticeSession {
  id            String              @id @default(uuid())
  userId        String
  paragraphId   String
  units         Json
  answers       Json
  accuracyScore Float               @default(0.0)
  qualityScore  Float               @default(0.0)
  speedScore    Float               @default(0.0)
  overallScore  Float               @default(0.0)
  status        SessionStatus       @default(IN_PROGRESS)
  startedAt     DateTime            @default(now())
  completedAt   DateTime?
  updatedAt     DateTime            @updatedAt

  user          User                @relation(fields: [userId], references: [id], onDelete: Cascade)
  paragraph     GeneratedParagraph  @relation(fields: [paragraphId], references: [id], onDelete: Cascade)

  @@index([userId])
  @@index([paragraphId])
  @@index([status])
  @@index([startedAt])
  @@map("practice_sessions")
}
```

---

## 枚举类型定义

### Grade（年级）

**用途**：用户年级分类，影响字数范围和推荐内容

| 枚举值 | 说明 | 字数范围 |
|--------|------|----------|
| PRIMARY | 小学 | 80-120 |
| JUNIOR | 初中 | 120-180 |
| SENIOR | 高中 | 180-250 |

**Swift 定义**：
```swift
enum Grade: String, Codable {
    case primary = "PRIMARY"
    case junior = "JUNIOR"
    case senior = "SENIOR"
    
    var wordCountRange: ClosedRange<Int> {
        switch self {
        case .primary: return 80...120
        case .junior: return 120...180
        case .senior: return 180...250
        }
    }
}
```

**Prisma 定义**：
```prisma
enum Grade {
  PRIMARY
  JUNIOR
  SENIOR
}
```

**API 表示**：`"primary"` | `"junior"` | `"senior"`（小写）

---

### Difficulty（难度）

**用途**：名句难度分级

| 枚举值 | 说明 |
|--------|------|
| EASY | 简单 |
| MEDIUM | 中等 |
| HARD | 困难 |

**Swift 定义**：
```swift
enum Difficulty: String, Codable {
    case easy = "EASY"
    case medium = "MEDIUM"
    case hard = "HARD"
}
```

**Prisma 定义**：
```prisma
enum Difficulty {
  EASY
  MEDIUM
  HARD
}
```

**API 表示**：`"easy"` | `"medium"` | `"hard"`（小写）

---

### ScoreLevel（评分等级）

**用途**：生成文段的评分等级分档

| 枚举值 | 说明 | 分数范围 |
|--------|------|----------|
| EXCELLENT | 优秀 | ≥85 |
| GOOD | 良好 | 70-84 |
| PASS | 及格 | 60-69 |
| POOR | 待提升 | <60 |

**Swift 定义**：
```swift
enum ScoreLevel: String, Codable {
    case excellent = "EXCELLENT"
    case good = "GOOD"
    case pass = "PASS"
    case poor = "POOR"
    
    static func from(score: Int) -> ScoreLevel {
        switch score {
        case 85...100: return .excellent
        case 70..<85: return .good
        case 60..<70: return .pass
        default: return .poor
        }
    }
}
```

**Prisma 定义**：
```prisma
enum ScoreLevel {
  EXCELLENT
  GOOD
  PASS
  POOR
}
```

**API 表示**：`"excellent"` | `"good"` | `"pass"` | `"poor"`（小写）

---

### PathStatus（学习路径状态）

**用途**：学习路径的进度状态

| 枚举值 | 说明 |
|--------|------|
| IN_PROGRESS | 进行中 |
| COMPLETED | 已完成 |

**Swift 定义**：
```swift
enum PathStatus: String, Codable {
    case inProgress = "IN_PROGRESS"
    case completed = "COMPLETED"
}
```

**Prisma 定义**：
```prisma
enum PathStatus {
  IN_PROGRESS
  COMPLETED
}
```

**API 表示**：`"in_progress"` | `"completed"`（小写下划线）

---

### SessionStatus（练习会话状态）

**用途**：练习会话的进度状态

| 枚举值 | 说明 |
|--------|------|
| IN_PROGRESS | 进行中 |
| COMPLETED | 已完成 |
| PAUSED | 已暂停 |

**Swift 定义**：
```swift
enum SessionStatus: String, Codable {
    case inProgress = "IN_PROGRESS"
    case completed = "COMPLETED"
    case paused = "PAUSED"
}
```

**Prisma 定义**：
```prisma
enum SessionStatus {
  IN_PROGRESS
  COMPLETED
  PAUSED
}
```

**API 表示**：`"in_progress"` | `"completed"` | `"paused"`（小写下划线）

---

## 关系图（Mermaid ER Diagram）

```mermaid
erDiagram
    User ||--o{ LearningPath : "creates"
    User ||--o{ PracticeSession : "performs"
    Quote ||--o{ LearningPath : "used in"
    LearningPath ||--o{ GeneratedParagraph : "generates"
    GeneratedParagraph ||--o{ PracticeSession : "practices on"
    
    User {
        uuid id PK
        string email UK
        boolean emailVerified
        string nickname
        enum grade
        int level
        int experience
        datetime createdAt
        datetime lastLoginAt
        datetime updatedAt
    }
    
    Quote {
        uuid id PK
        string content
        string author
        string source
        string theme
        enum difficulty
        text background
        text usageScenario
        int hotScore
        enum gradeLevel
        array tags
        boolean isActive
        datetime createdAt
        datetime updatedAt
    }
    
    LearningPath {
        uuid id PK
        uuid userId FK
        uuid quoteId FK
        json selections
        enum status
        datetime createdAt
        datetime completedAt
        datetime updatedAt
    }
    
    GeneratedParagraph {
        uuid id PK
        uuid learningPathId FK
        text content
        int wordCount
        int overallScore
        enum scoreLevel
        json dimensions
        json suggestions
        int regenerateCount
        string traceId
        boolean retrievalUsed
        datetime generatedAt
        datetime updatedAt
    }
    
    PracticeSession {
        uuid id PK
        uuid userId FK
        uuid paragraphId FK
        json units
        json answers
        float accuracyScore
        float qualityScore
        float speedScore
        float overallScore
        enum status
        datetime startedAt
        datetime completedAt
        datetime updatedAt
    }
```

---

## JSON 字段结构详解

### selections（选择历史）

**用途**：存储用户在渐进式选择流程中的每一轮选择

**JSON Schema**：
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "array",
  "minItems": 3,
  "items": {
    "type": "object",
    "required": ["roundIndex", "dimension", "selectedLevel", "options"],
    "properties": {
      "roundIndex": {
        "type": "integer",
        "minimum": 1,
        "description": "轮次索引（从1开始）"
      },
      "dimension": {
        "type": "string",
        "minLength": 1,
        "maxLength": 50,
        "description": "选择维度（如：情感基调、写作角度）"
      },
      "selectedLevel": {
        "type": "string",
        "minLength": 1,
        "maxLength": 50,
        "description": "用户选择的选项"
      },
      "options": {
        "type": "array",
        "minItems": 2,
        "maxItems": 4,
        "items": {
          "type": "string"
        },
        "description": "该轮所有可选项"
      }
    }
  }
}
```

**示例**：
```json
[
  {
    "roundIndex": 1,
    "dimension": "情感基调",
    "selectedLevel": "积极向上",
    "options": ["积极向上", "深沉内敛", "激昂热烈"]
  },
  {
    "roundIndex": 2,
    "dimension": "写作角度",
    "selectedLevel": "第一人称",
    "options": ["第一人称", "第三人称"]
  },
  {
    "roundIndex": 3,
    "dimension": "表达风格",
    "selectedLevel": "细腻描写",
    "options": ["细腻描写", "简洁有力", "华丽辞藻", "朴实无华"]
  }
]
```

---

### dimensions（评分维度）

**用途**：存储 AI 生成文段的四维度分数

**JSON Schema**：
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "object",
  "required": ["ideaDepth", "expressionAccuracy", "contentRichness", "structureCompleteness"],
  "properties": {
    "ideaDepth": {
      "type": "integer",
      "minimum": 0,
      "maximum": 25,
      "description": "思想深刻（0-25分）"
    },
    "expressionAccuracy": {
      "type": "integer",
      "minimum": 0,
      "maximum": 25,
      "description": "表达准确（0-25分）"
    },
    "contentRichness": {
      "type": "integer",
      "minimum": 0,
      "maximum": 25,
      "description": "内容充实（0-25分）"
    },
    "structureCompleteness": {
      "type": "integer",
      "minimum": 0,
      "maximum": 25,
      "description": "结构完整（0-25分）"
    }
  }
}
```

**示例**：
```json
{
  "ideaDepth": 23,
  "expressionAccuracy": 22,
  "contentRichness": 24,
  "structureCompleteness": 21
}
```

**验证规则**：
- 四维度之和 = overallScore
- 每个维度占比 25%

---

### units（练习单元）

**用途**：存储回忆练习的拆分单元及质量选项

**JSON Schema**：
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "array",
  "minItems": 5,
  "maxItems": 10,
  "items": {
    "type": "object",
    "required": ["unitIndex", "originalText", "options"],
    "properties": {
      "unitIndex": {
        "type": "integer",
        "minimum": 1
      },
      "originalText": {
        "type": "string",
        "minLength": 5,
        "maxLength": 200,
        "description": "原文片段"
      },
      "options": {
        "type": "array",
        "minItems": 4,
        "maxItems": 4,
        "items": {
          "type": "object",
          "required": ["quality", "text"],
          "properties": {
            "quality": {
              "type": "number",
              "enum": [1.0, 0.75, 0.5, 0.25],
              "description": "质量系数"
            },
            "text": {
              "type": "string",
              "description": "选项描述"
            }
          }
        }
      }
    }
  }
}
```

**示例**：
```json
[
  {
    "unitIndex": 1,
    "originalText": "运用这句名言，我想到了生活中的许多例子。",
    "options": [
      { "quality": 1.0, "text": "完全记得，能准确复述" },
      { "quality": 0.75, "text": "大致记得，有少量偏差" },
      { "quality": 0.5, "text": "部分记得，需要提示" },
      { "quality": 0.25, "text": "印象模糊，基本忘记" }
    ]
  }
]
```

---

## 前后端协作流程

### OpenAPI First 模式

**核心原则**：契约先行，数据模型定义一旦确定，前后端基于统一契约并行开发。

**流程**：

```mermaid
sequenceDiagram
    participant BE as 后端工程师
    participant Doc as DATA_MODELS.md
    participant FE as iOS 工程师
    
    BE->>Doc: 1. 更新数据模型（PR）
    Doc->>BE: 2. 评审通过
    BE->>BE: 3. 更新 Prisma Schema
    BE->>BE: 4. 编写 OpenAPI 规范
    BE->>FE: 5. 提供 OpenAPI + Mock Server
    
    par 并行开发
        BE->>BE: 6. 实现后端 API
        FE->>FE: 6. 基于 Mock 开发前端
    end
    
    BE->>FE: 7. 提供 Postman Collection
    FE->>BE: 8. 联调测试
    BE->>FE: 9. 问题修复
    FE->>BE: 10. 联调通过
```

### 联调清单

每次前后端联调必须验证以下内容：

#### 成功路径
- [ ] 正常请求返回符合 OpenAPI 定义
- [ ] 数据类型、字段名完全一致
- [ ] 枚举值符合定义

#### 失败路径
- [ ] 参数缺失/错误返回 400 + 错误码
- [ ] 认证失败返回 401
- [ ] 服务端错误返回 500 + traceId

#### 边界条件
- [ ] 空值处理（nullable 字段）
- [ ] 超长输入（字符串截断或拒绝）
- [ ] 特殊字符（emoji、HTML 标签）

#### 性能验证
- [ ] 响应时间在 SLO 范围内
- [ ] 并发请求无死锁
- [ ] 分页正确（如适用）

### 数据不一致的预防

**问题根源**：前后端独立定义模型，导致字段名、类型、枚举值不一致。

**预防措施**：

1. **唯一数据源**：本文档是唯一权威数据源
2. **代码生成**（可选）：使用工具从 OpenAPI 自动生成 Swift 模型
3. **契约测试**：后端编写契约测试，确保 API 实现与 OpenAPI 一致
4. **类型检查**：前端使用强类型语言（Swift），编译期捕获类型错误

---

## 图片与文件存储

### 存储方案

| 类型 | 存储位置 | 访问方式 | 说明 |
|------|----------|----------|------|
| **用户头像** | 对象存储（S3/OSS） | CDN URL | 公开访问 |
| **名句配图** | 对象存储（S3/OSS） | CDN URL | 公开访问，预加载缓存 |
| **生成文段** | PostgreSQL | 直接读取 | 文本内容，无需对象存储 |
| **语料文件** | 对象存储（S3/OSS） | 内部访问 | 训练数据，非公开 |
| **导出数据** | 临时对象存储 | 签名 URL | 24 小时过期 |

### 图片字段定义

**User 表扩展**（V2.0）：
```prisma
model User {
  // ... existing fields
  avatarUrl String?  @db.VarChar(500)  // 头像 URL（可选）
}
```

**Quote 表扩展**（V2.0）：
```prisma
model Quote {
  // ... existing fields
  coverImageUrl String?  @db.VarChar(500)  // 名句配图 URL（可选）
}
```

### 图片上传流程（V2.0）

```mermaid
sequenceDiagram
    participant iOS as iOS 客户端
    participant API as 后端 API
    participant S3 as 对象存储
    
    iOS->>API: 1. 请求上传凭证（POST /api/v1/upload/presign）
    API->>API: 2. 生成签名 URL（60s 有效）
    API->>iOS: 3. 返回签名 URL + 文件 Key
    iOS->>S3: 4. 直接上传图片到 S3（PUT）
    S3->>iOS: 5. 上传成功
    iOS->>API: 6. 通知上传完成（POST /api/v1/upload/confirm）
    API->>API: 7. 更新数据库（avatarUrl = CDN URL）
    API->>iOS: 8. 返回 CDN URL
```

### 图片处理规范

| 场景 | 尺寸 | 格式 | 压缩率 |
|------|------|------|--------|
| 用户头像（原图） | 400x400 | JPEG/PNG | 80% |
| 用户头像（缩略图） | 80x80 | JPEG | 70% |
| 名句配图（原图） | 1200x800 | JPEG | 85% |
| 名句配图（缩略图） | 300x200 | JPEG | 70% |

**iOS 处理示例**：
```swift
extension UIImage {
    func resized(to size: CGSize) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        defer { UIGraphicsEndImageContext() }
        draw(in: CGRect(origin: .zero, size: size))
        return UIGraphicsGetImageFromCurrentImageContext()
    }
    
    func compressed(quality: CGFloat = 0.8) -> Data? {
        return jpegData(compressionQuality: quality)
    }
}
```

---

## 数据迁移策略

### 版本管理

- **Schema 版本号**：使用 Prisma 迁移版本（如 `20251011_init`）
- **数据版本号**：在必要时使用 `schemaVersion` 字段（如 Core Data Model Version）

### 迁移原则

1. **向后兼容**：新增字段必须有默认值或可为空
2. **数据保护**：删除字段前必须确认无业务依赖
3. **测试验证**：迁移脚本在 Staging 环境验证通过后才能应用到 Production
4. **回滚准备**：每次迁移必须有对应的回滚脚本

### Core Data 迁移

- **轻量级迁移**：字段新增/删除/重命名（推荐）
- **重量级迁移**：复杂数据转换（需要自定义迁移代码）

---

## 变更历史

### 2025-10-11 (下午) - 补充协作流程与存储方案

- 新增"前后端协作流程"章节：
  - OpenAPI First 模式流程图
  - 联调清单（成功/失败/边界/性能）
  - 数据不一致的预防措施
- 新增"图片与文件存储"章节：
  - 存储方案表（头像/配图/文段/语料/导出）
  - 图片字段定义（avatarUrl/coverImageUrl，V2.0）
  - 图片上传流程（签名 URL + 直传 S3）
  - 图片处理规范（尺寸/格式/压缩率）

### 2025-10-11 (上午) - 初始版本

- 创建文档，定义 5 个核心实体（User/Quote/LearningPath/GeneratedParagraph/PracticeSession）
- 定义 6 个枚举类型（Grade/Difficulty/ScoreLevel/PathStatus/SessionStatus）
- 定义 3 个 JSON 字段结构（selections/dimensions/units）
- 绘制 ER 关系图
- 提供 Swift 和 Prisma 代码映射示例

---

## 参考文档

- [README.md](../README.md) - 项目概览
- [DEV_PLAN.md](../DEV_PLAN.md) - 开发计划
- [Prisma Schema Reference](https://www.prisma.io/docs/reference/api-reference/prisma-schema-reference)
- [Swift Data Documentation](https://developer.apple.com/documentation/swiftdata)
- [JSON Schema Specification](https://json-schema.org/)

