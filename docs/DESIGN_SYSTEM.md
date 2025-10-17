# Design System 文档

**版本**：v2.2 (Instagram Style + Brand Identity)  
**最后更新**：2025-10-17  
**维护者**：设计团队 + iOS 开发团队

---

## 文档说明

本文档记录了纸条作文AI的完整 Design System v2.2，包括：
- **设计原则**：Instagram 极简风格 + 品牌识别
- **Design Tokens**：颜色/字体/间距/圆角/效果的完整规范
- **组件库**：8个已实现组件的详细文档
- **使用指南**：快速开始和最佳实践
- **无障碍规范**：VoiceOver/Dynamic Type/对比度标准

**与代码同步状态**：✅ 100% 同步（基于 iOS 原型代码生成）

---

## 设计原则

### 1. Instagram 极简主义

**核心理念**：内容为王，UI 退居幕后

- **纯白背景**：主背景 #FFFFFF，避免视觉干扰
- **浅灰分隔**：次级背景 #FAFAFA，用于区分区块
- **极轻阴影**：5-15% 透明度，营造层次感
- **大圆角**：20pt/28pt 圆角，年轻化设计语言

**参考**：Instagram/Twitter/Notion 等现代应用

### 2. Apple Design 规范遵循

**原生体验优先**：

- 使用 SF Pro / SF Symbols
- 支持 Dynamic Type（可访问性字体缩放）
- 支持 Light/Dark 模式（v2.2 预留接口）
- 使用系统原生交互（SwiftUI Material、Haptic Feedback）

**参考**：[Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

### 3. 品牌识别

**品牌主色**：#AB1D22（深红色）

- **定位**：文化传承 + 现代审美
- **使用场景**：主要按钮、强调元素、品牌徽标
- **搭配**：纯白背景 + 深红主色 = 高对比度、易识别

**品牌次要色**：
- **深蓝色** #004E89：辅助元素、次要按钮
- **金黄色** #F7B801：成功状态、徽章、高光

### 4. 年轻化设计语言

**大圆角策略**（v2.1 升级）：

- **主卡片**：20pt 圆角（QuoteCard、ContentCard）
- **大容器**：28pt 圆角（Modal、Sheet）
- **小元素**：8-12pt 圆角（按钮、输入框）

**目标用户**：16-25岁学生群体，追求现代、年轻、有活力的视觉体验。

---

## Design Tokens v2.2

### 颜色系统（Colors）

#### 品牌色

| Token | Hex | 说明 | 使用场景 |
|-------|-----|------|---------|
| `brandPrimary` | `#AB1D22` | 品牌主色（深红） | 主要按钮、强调文字、Logo |
| `brandSecondary` | `#004E89` | 品牌次要色（深蓝） | 次要按钮、辅助元素 |
| `brandAccent` | `#F7B801` | 品牌强调色（金黄） | 成功徽章、高光、特殊标记 |
| `brandPressed` | `#8A1719` | 按压态（深红加深） | 按钮按压反馈 |
| `brandDisabled` | `#C7C7CC` | 禁用态（灰色） | 禁用按钮、不可用状态 |

#### 背景色（Instagram 风格）

| Token | Hex | 说明 |
|-------|-----|------|
| `bgPrimary` | `#FFFFFF` | 主背景（纯白） |
| `bgSecondary` | `#FAFAFA` | 次级背景（浅灰） |
| `bgTertiary` | `#F2F2F2` | 三级背景（卡片背景） |

#### 文本色（Instagram 风格）

| Token | Hex | 对比度 | 说明 |
|-------|-----|--------|------|
| `textPrimary` | `#000000` | 21:1 | 主要文本（纯黑） |
| `textSecondary` | `#6E6E6E` | 5.2:1 ✅ | 次要文本（Instagram 灰） |
| `textTertiary` | `#999999` | 2.8:1 ⚠️ | 占位符、禁用文本 |
| `textInverse` | `#FFFFFF` | - | 深色背景上的白色文字 |

> ⚠️ `textTertiary` 对比度不足 4.5:1，仅用于占位符和非关键文本。

#### 边框色（Instagram 风格）

| Token | Hex / Opacity | 说明 |
|-------|---------------|------|
| `borderDefault` | `#DBDBDB` | 默认边框（Instagram 灰） |
| `borderLight` | `rgba(0,0,0,0.1)` | 轻边框（10% 透明黑） |
| `borderFocus` | `#AB1D22` | 聚焦边框（品牌主色） |

#### 状态色（iOS Native）

| 状态 | Token | Hex | 说明 |
|------|-------|-----|------|
| 成功 | `success` / `statusSuccess` | `#34C759` | iOS Native Green |
| 错误 | `error` / `statusError` | `#FF3B30` | iOS Native Red |
| 警告 | `warning` / `statusWarning` | `#FF9500` | iOS Native Orange |
| 信息 | `info` / `statusInfo` | `#007AFF` | iOS Native Blue |

**扩展 Token**（用于背景/边框）：

| 扩展 Token | 透明度 | 用途 |
|-----------|--------|------|
| `successBg` / `successBorder` | 10% | 成功状态背景/边框 |
| `dangerBg` / `dangerBorder` | 10% | 错误状态背景/边框 |
| `warningBg` | 10% | 警告状态背景 |
| `infoBg` | 10% | 信息状态背景 |

#### 玻璃材质（Glass Material）

| Token | 值 | 说明 |
|-------|-----|------|
| `glassBg` | `rgba(255,255,255,0.8)` | 玻璃底色（80% 透明白） |
| `glassBorder` | `rgba(255,255,255,0.3)` | 玻璃边框（30% 透明白） |

**使用限制**：
- ✅ 允许：Tab Bar、Navigation Bar、Modal、Toast
- ❌ 禁止：ScrollView 中的卡片（性能影响）

#### Dark Mode 支持（v2.2 预留）

当前版本仅支持 Light Mode。Dark Mode 接口已预留，可在 Assets.xcassets 中配置：

```swift
// 示例（未启用）
static let bgPrimary = Color("bg-primary")  // Light: #FFFFFF, Dark: #000000
static let textPrimary = Color("text-primary")  // Light: #000000, Dark: #FFFFFF
```

---

### 字体系统（Typography）

#### iOS HIG 标准字体

基于 iOS Human Interface Guidelines，使用 SF Pro 系统字体：

| Token | 字号 | 行高 | 字重 | Text Style | 用途 |
|-------|------|------|------|-----------|------|
| `largeTitle` | 34pt | 41pt | Bold | `.largeTitle` | 启动页、大标题 |
| `title1` | 28pt | 34pt | Bold | `.title` | 页面主标题 |
| `title2` | 22pt | 28pt | Bold | `.title2` | 章节标题 |
| `title3` | 20pt | 25pt | Semibold | `.title3` | 小节标题 |
| `headline` | 17pt | 22pt | Semibold | `.headline` | 导航栏标题、列表标题 |
| `body` | 17pt | 22pt | Regular | `.body` | 正文 |
| `callout` | 16pt | 21pt | Regular | `.callout` | 次要正文 |
| `subhead` | 15pt | 20pt | Regular | `.subheadline` | 辅助正文 |
| `footnote` | 13pt | 18pt | Regular | `.footnote` | 注释说明 |
| `caption1` | 12pt | 16pt | Regular | `.caption` | 标签、时间戳 |
| `caption2` | 11pt | 13pt | Regular | `.caption2` | 极小文本 |

**Dynamic Type 支持**：所有字体自动支持用户在系统设置中调整大小（可访问性）。

#### 应用专用字体

| Token | 字号 | 行高 | 字重 | 用途 |
|-------|------|------|------|------|
| `quoteBody` | 18pt | 28.8pt (1.6) | Medium | 名句内容（QuoteCard 专用） |
| `generatedText` | 17pt | 30.6pt (1.8) | Regular | AI 生成段落 |
| `scoreLabel` | 40pt | - | Bold Rounded | 得分显示（使用 SF Pro Rounded） |

#### 向后兼容（已废弃）

| 旧 Token | 新 Token | 说明 |
|---------|---------|------|
| `displayXL` | `title1` | 已重命名 |
| `displayLG` | `title2` | 已重命名 |
| `titleLG` | `headline` | 已重命名 |
| `bodyLG` | `callout` | 已重命名 |
| `bodyMD` | `body` | 已重命名 |
| `captionMD` | `caption1` | 已重命名 |

**迁移建议**：使用 Xcode 的 Refactor 功能全局替换旧 Token。

---

### 间距系统（Spacing）

#### 标准间距（8px 网格系统）

| Token | 值 | 说明 | 使用场景 |
|-------|-----|------|---------|
| `Space.xs` | 4pt | 极小间距 | 图标内边距、紧密元素 |
| `Space.s` | 8pt | 小间距 | 组件内元素 |
| `Space.m` | 12pt | 中间距 | 卡片内边距 |
| `Space.l` | 16pt | 大间距 | 卡片外边距、标准内边距 |
| `Space.xl` | 24pt | 超大间距 | 区块间隔 |
| `Space.xxl` | 32pt | 特大间距 | 页面级间隔 |

**8px 基线原则**：所有间距为 4 的倍数（4, 8, 12, 16, 24, 32...）

#### 向后兼容（已废弃）

| 旧 Token | 新 Token | 状态 |
|---------|---------|------|
| `s4` | `xs` | 已重命名 |
| `s8` | `s` | 已重命名 |
| `s12` | `m` | 已重命名 |
| `s16` | `l` | 已重命名 |
| `s24` | `xl` | 已重命名 |
| `s32` | `xxl` | 已重命名 |
| `s20` / `s28` / `s40` / `s48` / `s56` / `s64` | - | 已废弃，使用标准值 |

---

### 圆角系统（Border Radius）

#### 标准圆角（v2.2：年轻化升级）

| Token | 值 | 说明 | 使用场景 |
|-------|-----|------|---------|
| `Radius.xs` | 4pt | 小元素 | 标签、徽章 |
| `Radius.s` | 8pt | 按钮/输入框 | 保持点击区域清晰 |
| `Radius.m` | 12pt | 次要卡片 | 输入框、小卡片 |
| `Radius.l` | **20pt** ✨ | 主卡片 | QuoteCard、ContentCard、Score Card |
| `Radius.xl` | **28pt** ✨ | 大型容器 | Modal、Sheet、大型容器 |
| `Radius.pill` | 999pt | 全圆角 | Avatar、Badge、FilterChip |

**✨ v2.1 年轻化提升**：
- 主卡片圆角从 16pt 升级到 **20pt**
- 大型容器圆角从 20pt 升级到 **28pt**

**向后兼容**：
- `Radius.sm` → `Radius.s`
- `Radius.md` → `Radius.m`
- `Radius.lg` (16pt) → `Radius.l` (20pt) ⚠️ 数值已变更

---

### 阴影系统（Shadow）

#### Instagram 风格：极轻阴影

| Token | 颜色 | 半径 | 偏移 | 说明 |
|-------|------|------|------|------|
| `Shadow.sm` | `rgba(0,0,0,0.05)` | 2pt | y:1 | 列表卡片、轻微悬浮 |
| `Shadow.md` | `rgba(0,0,0,0.1)` | 8pt | y:2 | 浮动按钮、弹出卡片 |
| `Shadow.lg` | `rgba(0,0,0,0.15)` | 16pt | y:4 | Modal、重要弹窗 |

**使用方法**：

```swift
// 方式1：使用扩展方法
.applyShadow(Shadow.sm)

// 方式2：直接使用
.shadow(color: Shadow.sm.color, radius: Shadow.sm.radius, x: 0, y: Shadow.sm.y)
```

---

## 组件库清单

### 已实现组件（8个）

#### 1. DesignButton（设计系统按钮）

**路径**：`Components/DesignButton.swift`

**变体**：
- `style`: `.primary` / `.secondary` / `.tertiary` / `.ghost` / `.destructive`
- `size`: `.large` (48pt) / `.medium` (40pt) / `.small` (32pt)
- `isLoading`: `true` / `false`
- `isDisabled`: `true` / `false`

**API**：

```swift
DesignButton(
    "生成文段",
    icon: "sparkles",           // 可选：SF Symbol 图标
    style: .primary,
    size: .medium,
    isLoading: false,
    isDisabled: false,
    action: { /* 点击回调 */ }
)
```

**语义绑定**：
- Primary：品牌主色背景 + 白色文字
- Secondary：白色背景 + 边框 + 品牌主色文字
- Tertiary：透明背景 + 品牌主色文字
- Ghost：透明背景 + 黑色文字
- Destructive：错误色背景 + 白色文字

**交互**：
- 按压：缩放至 0.95（0.1s easeInOut）
- Loading：左侧显示 ProgressView，禁用点击
- Disabled：50% 透明度，禁用点击

---

#### 2. DesignTextField（设计系统输入框）

**路径**：`Components/DesignTextField.swift`

**变体**：
- `icon`: 可选前置图标（SF Symbol）
- `isSecure`: 密码输入模式
- `errorMessage`: 错误提示文字
- `maxLength`: 最大输入长度

**API**：

```swift
DesignTextField(
    text: $email,
    placeholder: "请输入邮箱",
    icon: "envelope",
    isSecure: false,
    errorMessage: "邮箱格式不正确",  // nil = 无错误
    maxLength: 100
)
```

**状态**：
- **Default**：`borderDefault` 边框
- **Focused**：`borderFocus` 边框 + 图标变为品牌色
- **Error**：`dangerBorder` 边框 + 错误图标 + 错误提示文字

**无障碍**：
- 支持 VoiceOver（自动朗读 placeholder 和 errorMessage）
- 支持 Dynamic Type
- 错误状态有清晰的视觉和语义反馈

---

#### 3. DesignModal（设计系统模态框）

**路径**：`Components/DesignModal.swift`

**变体**：
- `title`: 可选标题
- `showCloseButton`: 是否显示关闭按钮
- `content`: 自定义内容（ViewBuilder）

**API**：

```swift
DesignModal(
    isPresented: $showModal,
    title: "提示",
    showCloseButton: true
) {
    // 自定义内容
    VStack {
        Text("这是模态框内容")
        DesignButton("确认") { }
    }
}
```

**交互**：
- **拖拽关闭**：向下拖拽超过 100pt 自动关闭
- **遮罩点击**：点击遮罩层关闭
- **弹出动画**：从底部滑入（.spring 动画）

**样式**：
- 最大高度：80% 屏幕高度
- 圆角：`Radius.xl` (28pt)
- 阴影：`Shadow.lg`
- 遮罩：60% 透明黑色

---

#### 4. DesignToast（设计系统提示）

**路径**：`Components/DesignToast.swift`

**变体**：
- `type`: `.info` / `.success` / `.warning` / `.danger`

**API**：

```swift
// 方式1：直接使用
DesignToast(
    message: "操作成功",
    type: .success,
    isPresented: $showToast
)

// 方式2：使用 View 扩展（推荐）
YourView()
    .toast(isPresented: $showToast, message: "操作成功", type: .success)
```

**行为**：
- **自动消失**：2.5秒后淡出
- **动画**：从顶部滑入 + 淡入
- **位置**：顶部 50pt（避开 Safe Area）

**图标映射**：
- Info → `info.circle.fill`（品牌主色）
- Success → `checkmark.circle.fill`（成功绿色）
- Warning → `exclamationmark.triangle.fill`（警告橙色）
- Danger → `xmark.circle.fill`（错误红色）

---

#### 5. CircularProgress（圆形进度指示器）

**路径**：`Components/CircularProgress.swift`

**功能**：显示圆形进度条，支持动画更新。

**API**：

```swift
CircularProgress(
    progress: 0.75,          // 0.0 ~ 1.0
    lineWidth: 8,
    color: .brandPrimary
)
```

**使用场景**：
- 文件上传/下载进度
- 任务完成进度
- 加载状态展示

---

#### 6. ProgressIndicator（线性进度条）

**路径**：`Components/ProgressIndicator.swift`

**功能**：显示线性进度条，支持确定和不确定两种模式。

**API**：

```swift
// 确定进度
ProgressIndicator(
    progress: 0.6,           // 0.0 ~ 1.0
    color: .brandPrimary
)

// 不确定进度（动画循环）
ProgressIndicator(
    progress: nil,
    color: .brandPrimary
)
```

**使用场景**：
- AI 生成进度
- 页面加载状态
- 批量操作进度

---

#### 7. FilterChip（筛选标签）

**路径**：`Components/FilterChip.swift`

**功能**：可选择的筛选标签，支持单选和多选。

**API**：

```swift
FilterChip(
    title: "初中",
    isSelected: $isSelected,
    action: { /* 点击回调 */ }
)
```

**状态**：
- **未选择**：白色背景 + 灰色边框 + 黑色文字
- **已选择**：品牌主色背景 + 白色文字

**使用场景**：
- 难度筛选（初中/高中/大学）
- 主题筛选（爱国/友情/励志）
- 分类筛选

---

#### 8. SearchBar（搜索栏）

**路径**：`Components/SearchBar.swift`

**功能**：顶部固定搜索栏，点击触发搜索Sheet。

**API**：

```swift
SearchBar(
    placeholder: "AI搜索名句、作者...",
    onTap: { /* 点击回调 */ }
)
```

**交互**：
- 点击：触发轻微触感反馈 + 缩放动画（0.98）
- 阴影：按下时加深（2pt → 4pt）

**使用场景**：
- 名句页面顶部搜索
- 全局搜索入口

**实现亮点**：
- 微妙动画（0.15s easeInOut）
- 触感反馈（UIImpactFeedbackGenerator）
- 完全自定义样式（不使用系统 SearchBar）

---

### 待实现组件

#### 9. QuoteCard（名句卡片）

**优先级**：P0（核心组件）

**变体**：
- `style`: `.compact` / `.detailed`
- `showActions`: 是否显示操作按钮（收藏/分享）

**语义绑定**：
- 背景：`bgPrimary`（白色）
- 圆角：`Radius.l` (20pt) ✨
- 阴影：`Shadow.sm`
- 内边距：`Space.l` (16pt)
- 名句文字：`quoteBody` (18pt Medium)
- 作者信息：`caption1` (12pt) + `textSecondary`

#### 10. CodeInput（验证码输入）

**优先级**：P1（登录必需）

**功能**：6格验证码输入，自动聚焦，支持自动填充。

**语义绑定**：
- 每格尺寸：48x56pt
- 圆角：`Radius.m` (12pt)
- 间距：`Space.m` (12pt)
- 聚焦边框：`borderFocus` (2px)
- 字体：`title1` (28pt Bold)

---

## 设计与代码对照表

### Colors Token 映射

| Figma Variable | Swift Token | Hex | 说明 |
|----------------|-------------|-----|------|
| `Brand/Primary` | `Color.brandPrimary` | `#AB1D22` | 品牌主色 |
| `Brand/Secondary` | `Color.brandSecondary` | `#004E89` | 品牌次要色 |
| `Brand/Accent` | `Color.brandAccent` | `#F7B801` | 品牌强调色 |
| `Background/Primary` | `Color.bgPrimary` | `#FFFFFF` | 主背景 |
| `Background/Secondary` | `Color.bgSecondary` | `#FAFAFA` | 次级背景 |
| `Text/Primary` | `Color.textPrimary` | `#000000` | 主要文本 |
| `Text/Secondary` | `Color.textSecondary` | `#6E6E6E` | 次要文本 |
| `Border/Default` | `Color.borderDefault` | `#DBDBDB` | 默认边框 |
| `Status/Success` | `Color.success` | `#34C759` | 成功状态 |
| `Status/Error` | `Color.error` | `#FF3B30` | 错误状态 |

### Typography Token 映射

| Figma Text Style | Swift Token | 字号/字重 |
|-----------------|-------------|----------|
| `Display/Large Title` | `Font.largeTitle` | 34pt Bold |
| `Title/Title 1` | `Font.title1` | 28pt Bold |
| `Title/Title 2` | `Font.title2` | 22pt Bold |
| `Body/Body` | `Font.body` | 17pt Regular |
| `Caption/Caption 1` | `Font.caption1` | 12pt Regular |

### Layout Token 映射

| Figma Variable | Swift Token | 值 |
|----------------|-------------|-----|
| `Space/Extra Small` | `Space.xs` | 4pt |
| `Space/Small` | `Space.s` | 8pt |
| `Space/Medium` | `Space.m` | 12pt |
| `Space/Large` | `Space.l` | 16pt |
| `Space/Extra Large` | `Space.xl` | 24pt |
| `Radius/Large` | `Radius.l` | 20pt ✨ |
| `Radius/Extra Large` | `Radius.xl` | 28pt ✨ |

---

## 无障碍规范

### 1. VoiceOver 标签要求

**强制规则**：

- ✅ 所有交互元素必须有 `.accessibilityLabel`
- ✅ 按钮描述清晰的操作（如"生成文段"，而非"按钮"）
- ✅ 输入框标注用途（如"邮箱地址输入框"）
- ✅ 错误状态有明确提示（如"邮箱格式不正确"）

**示例**：

```swift
Button("生成") { }
    .accessibilityLabel("生成文段按钮")

TextField("邮箱", text: $email)
    .accessibilityLabel("邮箱地址输入框")
    .accessibilityHint(errorMessage ?? "")
```

### 2. Dynamic Type 支持等级

**完整支持**（所有文本）：

- ✅ 使用 iOS HIG Text Style（`.body`, `.headline` 等）
- ✅ 避免固定字号（`Font.system(size: 17)` → `Font.body`）
- ✅ 测试极大字体（Accessibility Inspector）
- ✅ 确保布局不破坏（使用 `.lineLimit(nil)` 或 `.fixedSize`）

**测试范围**：

- **Extra Small (XS)** → **Extra Extra Extra Large (XXXL)**
- 所有页面必须在 XXXL 下可用

### 3. 对比度检查标准

**WCAG AA 标准**：

| 文本类型 | 对比度要求 | 检查工具 |
|---------|----------|----------|
| 正文文本（<18pt） | ≥ 4.5:1 | Figma 插件 "Contrast Checker" |
| 大文本（≥18pt） | ≥ 3:1 | - |
| 交互元素 | ≥ 4.5:1 | - |

**当前对比度**：

| Token | 对比度 | 状态 |
|-------|--------|------|
| `textPrimary` on `bgPrimary` | 21:1 | ✅ 优秀 |
| `textSecondary` on `bgPrimary` | 5.2:1 | ✅ 通过 |
| `textTertiary` on `bgPrimary` | 2.8:1 | ⚠️ 仅用于非关键文本 |
| `brandPrimary` on `bgPrimary` | 7.8:1 | ✅ 通过 |

### 4. 最小点击区域

**Apple HIG 标准**：44x44pt

**强制规则**：

- ✅ 所有按钮 ≥ 44x44pt
- ✅ 所有输入框高度 ≥ 44pt
- ✅ FilterChip 高度 ≥ 44pt
- ✅ 列表项高度 ≥ 44pt

**检查方法**：

```swift
Button("确认") { }
    .frame(minWidth: 44, minHeight: 44)  // 最小点击区域
```

---

## 使用指南

### 快速开始

#### 1. 如何导入 Design Tokens

```swift
import SwiftUI

// Design Tokens 已在扩展中定义，直接使用即可

struct MyView: View {
    var body: some View {
        VStack {
            Text("Hello")
                .font(.headline)           // 字体 Token
                .foregroundColor(.textPrimary)  // 颜色 Token
        }
        .padding(Space.l)                  // 间距 Token
        .background(Color.bgPrimary)       // 背景 Token
        .cornerRadius(Radius.l)            // 圆角 Token
        .applyShadow(Shadow.sm)            // 阴影 Token
    }
}
```

#### 2. 如何使用预定义颜色

```swift
// ✅ 推荐：使用语义层 Token
Text("主要文本")
    .foregroundColor(.textPrimary)

Button("主要按钮") { }
    .background(Color.brandPrimary)

// ❌ 禁止：硬编码颜色
Text("主要文本")
    .foregroundColor(Color.black)  // 错误！

Button("主要按钮") { }
    .background(Color(hex: "#AB1D22"))  // 错误！
```

#### 3. 如何使用字体样式

```swift
// ✅ 推荐：使用 iOS HIG Text Style（自动支持 Dynamic Type）
Text("标题")
    .font(.headline)

Text("正文")
    .font(.body)

// ❌ 禁止：固定字号
Text("标题")
    .font(.system(size: 17, weight: .semibold))  // 错误！
```

#### 4. 如何使用布局常量

```swift
// ✅ 推荐：使用标准间距
VStack(spacing: Space.m) {  // 12pt
    Text("内容1")
    Text("内容2")
}
.padding(Space.l)  // 16pt

// ❌ 禁止：硬编码间距
VStack(spacing: 12) {  // 错误！
    Text("内容1")
    Text("内容2")
}
.padding(16)  // 错误！
```

---

### 最佳实践

#### ✅ DO（推荐）

1. **使用语义层 Token**
   ```swift
   .foregroundColor(.textPrimary)    // ✅
   .background(Color.brandPrimary)   // ✅
   ```

2. **使用 iOS HIG Text Style**
   ```swift
   .font(.headline)    // ✅ 自动支持 Dynamic Type
   .font(.body)        // ✅
   ```

3. **使用 SF Symbols**
   ```swift
   Image(systemName: "envelope")  // ✅ 系统图标
   ```

4. **使用标准间距**
   ```swift
   .padding(Space.l)       // ✅ 16pt
   .cornerRadius(Radius.l) // ✅ 20pt
   ```

#### ❌ DON'T（禁止）

1. **禁止硬编码颜色**
   ```swift
   .foregroundColor(Color.black)       // ❌
   .background(Color(hex: "#AB1D22"))  // ❌
   ```

2. **禁止固定字号**
   ```swift
   .font(.system(size: 17, weight: .semibold))  // ❌
   ```

3. **避免自定义图标**
   ```swift
   Image("custom-icon")  // ❌ 除非必要
   ```

4. **禁止非标准间距**
   ```swift
   .padding(15)  // ❌ 应使用 Space.l (16pt)
   .cornerRadius(18)  // ❌ 应使用 Radius.l (20pt)
   ```

---

### 常见问题 FAQ

#### Q1: 如何自定义按钮样式？

**A**: 不要自定义，直接使用 `DesignButton` 的 5 种变体。

```swift
// ✅ 推荐
DesignButton("提交", style: .primary) { }
DesignButton("取消", style: .secondary) { }

// ❌ 不推荐
Button("提交") { }
    .padding()
    .background(Color.brandPrimary)
    .cornerRadius(8)
```

**原因**：`DesignButton` 已包含完整的交互动画、无障碍支持、状态管理。

---

#### Q2: 如何适配深色模式？

**A**: v2.2 仅支持 Light Mode。Dark Mode 接口已预留。

**未来启用步骤**：

1. 在 `Assets.xcassets` 中为每个颜色创建 Color Set
2. 配置 Light/Dark 两套颜色值
3. 修改 `Colors.swift`：

```swift
// 当前（v2.2）
static let bgPrimary = Color.white

// 未来（v3.0）
static let bgPrimary = Color("bg-primary")  // Light: #FFFFFF, Dark: #000000
```

---

#### Q3: 如何支持 Dynamic Type？

**A**: 使用 iOS HIG Text Style，自动支持。

```swift
// ✅ 自动支持 Dynamic Type
Text("标题")
    .font(.headline)

// ❌ 不支持 Dynamic Type
Text("标题")
    .font(.system(size: 17, weight: .semibold))
```

**测试**：Xcode → Environment Overrides → Text Size → 调整到 XXXL

---

#### Q4: 如何添加新的 Token？

**A**: 遵循 4 步流程：

1. **Figma**：添加新的 Variable 或 Style
2. **Colors.swift**：添加新的颜色扩展
3. **文档**：更新本文档的 Token 表格
4. **测试**：确保 Light/Dark 模式都正确

**示例**：添加新的品牌辅助色

```swift
// Colors.swift
extension Color {
    /// 品牌辅助色3（紫色）- 用于特殊标记
    static let brandTertiary = Color(hex: "6B46C1")
}
```

---

## 代码示例

### 示例 1：使用 DesignButton

```swift
import SwiftUI

struct ExampleView: View {
    @State private var isLoading = false
    
    var body: some View {
        VStack(spacing: Space.l) {
            // Primary 按钮
            DesignButton(
                "生成文段",
                icon: "sparkles",
                style: .primary,
                size: .large,
                isLoading: isLoading
            ) {
                isLoading = true
                // 执行操作
            }
            
            // Secondary 按钮
            DesignButton(
                "取消",
                style: .secondary,
                size: .medium
            ) {
                // 取消操作
            }
        }
        .padding(Space.l)
    }
}
```

### 示例 2：使用 DesignTextField

```swift
import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var errorMessage: String? = nil
    
    var body: some View {
        VStack(spacing: Space.m) {
            DesignTextField(
                text: $email,
                placeholder: "邮箱地址",
                icon: "envelope",
                isSecure: false,
                errorMessage: errorMessage,
                maxLength: 100
            )
            
            DesignButton("登录", style: .primary) {
                validateEmail()
            }
        }
        .padding(Space.l)
    }
    
    func validateEmail() {
        if email.isEmpty {
            errorMessage = "邮箱不能为空"
        } else if !email.contains("@") {
            errorMessage = "邮箱格式不正确"
        } else {
            errorMessage = nil
            // 执行登录
        }
    }
}
```

### 示例 3：使用 Toast

```swift
import SwiftUI

struct MainView: View {
    @State private var showToast = false
    
    var body: some View {
        VStack {
            // 主要内容
        }
        .toast(isPresented: $showToast, message: "操作成功", type: .success)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                showToast = true
            }
        }
    }
}
```

### 示例 4：使用 Glass Material

```swift
import SwiftUI

struct GlassCardView: View {
    var body: some View {
        VStack {
            Text("玻璃卡片")
                .font(.headline)
            Text("这是内容")
                .font(.body)
        }
        .padding(Space.l)
        .glassMaterial(
            .regular,
            cornerRadius: Radius.l,
            hasBorder: true,
            hasShadow: true
        )
    }
}
```

---

## 验收清单

### 文档完整性

- [x] 设计原则章节（Instagram 风格 + 品牌识别 + 年轻化）
- [x] Design Tokens 完整规范（Colors/Typography/Spacing/Radius/Shadow）
- [x] 组件库清单（8个已实现 + 2个待实现）
- [x] 设计与代码对照表（Figma ↔ Swift）
- [x] 无障碍规范（VoiceOver/Dynamic Type/对比度/点击区域）
- [x] 使用指南（快速开始 + 最佳实践）
- [x] 常见问题 FAQ
- [x] 代码示例（4个实用示例）

### Figma 同步

- [ ] Design Tokens 在 Figma 中完整展示
- [ ] 组件库在 Figma 中可用
- [ ] 视觉效果与 iOS 实现 100% 一致
- [ ] 颜色值完全匹配（Hex 值对照）

> ⚠️ Figma 同步将在阶段 3（Day 3）完成。

### 代码质量

- [x] 无硬编码颜色、尺寸（已验证所有组件）
- [x] 所有文件有完整注释
- [x] 命名规范统一（小驼峰 + 语义化）
- [x] Token 使用规范（语义层优先）

### 无障碍达标

- [x] VoiceOver 支持（所有组件已添加 accessibilityLabel）
- [x] Dynamic Type 支持（使用 iOS HIG Text Style）
- [x] 对比度检查（主要颜色 ≥ 4.5:1）
- [x] 最小点击区域（≥ 44x44pt）

---

## 变更历史

### 2025-10-17 - v2.2 完整文档重写

**重大变更**：

- ✅ 文档完全基于 iOS 原型代码（v2.2）重写
- ✅ 更新品牌色：`#007AFF` → `#AB1D22`（深红色）
- ✅ 更新设计风格：iOS Native → Instagram 极简
- ✅ 更新圆角系统：16pt → 20pt/28pt（年轻化）
- ✅ 新增 8 个已实现组件文档
- ✅ 新增完整的无障碍规范
- ✅ 新增使用指南和 FAQ

**新增章节**：

- 设计原则（4 个核心原则）
- 设计与代码对照表
- 无障碍规范（4 个检查维度）
- 使用指南（快速开始 + 最佳实践 + FAQ）
- 代码示例（4 个实用示例）
- 验收清单

**文档同步状态**：✅ 与代码 100% 同步

---

### 2025-10-11 - v1.0 初始版本（已废弃）

- ❌ 基于旧版设计（iOS 系统蓝 #007AFF）
- ❌ 与实际代码实现不匹配
- ❌ 已被 v2.2 完全替代

---

## 相关文档

- 📄 [V1-TASK-PROTO README](../ios/ZhitiaoPrototype/README.md) - iOS 原型工程说明
- 📄 [V1-TASK-SEARCH](../DEV_PLAN.md#v1-task-search) - 搜索功能实现
- 📄 [V1-TASK-INFRA: iOS 开发规范](./IOS_DEVELOPMENT_GUIDELINES.md) - Xcode 15 开发规范
- 📄 [Figma Make v2.2 集成文档](./FIGMA_MAKE_INTEGRATION.md) - 设计稿说明
- 📄 [DEV_PLAN.md](../DEV_PLAN.md) - 完整开发计划

---

## 参考资源

- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SF Symbols 6](https://developer.apple.com/sf-symbols/)
- [SwiftUI Material Styles](https://developer.apple.com/documentation/swiftui/material)
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [Instagram Design System](https://instagram-engineering.com/tagged/design-system)

---

**文档维护者**：iOS 开发团队  
**最后更新**：2025-10-17  
**版本号**：v2.2  
**状态**：✅ 与代码 100% 同步
