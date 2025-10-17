# Figma Make 补充提示词 - 未实现页面

**版本**: 1.0 (补充版)  
**生成时间**: 2025-10-15  
**基于**: figmamake.md v2.2  
**目标平台**: iOS (SwiftUI) 或 Web (React/TypeScript)  
**目标**: 生成首次遗漏的 17 个页面设计稿

---

## 📋 本次生成目标

**重要提示**: 本文档是 `figmamake.md` 的补充，专门针对首次 Figma Make 生成时**未实现的 17 个页面**。

### 已生成页面（无需重复）

以下5个页面已在第一次生成，**本次无需生成**：
- ✅ 3.1 QuoteListView
- ✅ 3.2 QuoteDetailView  
- ✅ 4.1 SelectionView
- ✅ 5.1 GenerationView
- ✅ 5.2 GenerationResultView

### 本次需要生成的页面（17 个）

**优先级 P0（核心流程，7页）**:
1. 🎯 1.1 SplashView (启动页)
2. 🎯 1.2 OnboardingView (首次引导)
3. 🎯 2.1 AuthEmailView (邮箱输入页)
4. 🎯 2.2 AuthVerifyCodeView (验证码输入页)
5. 🎯 2.3 AuthGradeView (年级选择页)
6. 🎯 3.3 QuoteSearchView (名句搜索页)
7. 🎯 9.4 MainTabView (主标签栏)

**优先级 P1（重要功能，6页）**:
8. 📌 4.2 SelectionProgressView (选择进度回顾)
9. 📌 6.1 PracticeIntroView (练习准备页)
10. 📌 6.2 PracticeSessionView (练习进行页)
11. 📌 6.3 PracticeResultView (练习结果页)
12. 📌 8.1 SettingsView (设置页)
13. 📌 8.2 ProfileStatsView (数据统计页)

**优先级 P2（补充页面，4页）**:
14. 🔧 7.1 LevelUpModal (升级弹窗)
15. 🔧 9.1 ErrorView (通用错误页)
16. 🔧 9.2 NoConnectionView (无网络页)
17. 🔧 9.3 LoadingView (通用加载页)

---

## 🎨 Design Tokens（与 figmamake.md 一致）

**请严格使用以下 Design Tokens**，确保与已生成页面视觉一致：

### 颜色系统（核心锁定）

```css
/* Brand Colors */
--brand-primary: #AB1D22;    /* 深红，主按钮、强调色 */
--brand-secondary: #004E89;  /* 深蓝，信息高亮 */
--brand-accent: #F7B801;     /* 金黄，成功/奖励 */

/* Instagram Gray Scale */
--text-primary: #000000;     /* 纯黑，标题正文 */
--text-secondary: #6E6E6E;   /* Instagram 灰，描述文字 */
--text-tertiary: #999999;    /* 浅灰，占位符/禁用 */
--background-primary: #FFFFFF;
--background-secondary: #FAFAFA;
--background-tertiary: #F2F2F2;

/* Semantic Colors (iOS Native) */
--success: #34C759;
--warning: #FF9500;
--error: #FF3B30;
--info: #007AFF;
```

### 圆角系统（v2.1 年轻化提升）

```css
--radius-sm: 8px;
--radius-md: 12px;
--radius-lg: 20px;   /* 卡片主圆角，年轻化增强 */
--radius-xl: 28px;   /* 大型容器圆角 */
```

### 阴影系统（Ultra-Light）

```css
--shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.05);
--shadow-md: 0 2px 8px rgba(0, 0, 0, 0.08);
--shadow-lg: 0 4px 16px rgba(0, 0, 0, 0.12);
```

### 字体系统（SF Pro）

| 类型 | 字号 | 字重 | 行高 | 用途 |
|-----|------|------|------|------|
| Large Title | 34pt | Bold | 41pt | 启动页、大标题 |
| Title 1 | 28pt | Bold | 34pt | 页面主标题 |
| Title 2 | 22pt | Bold | 28pt | 区块标题 |
| Title 3 | 20pt | Semibold | 25pt | 小节标题 |
| Headline | 17pt | Semibold | 22pt | 导航栏标题 |
| Body | 17pt | Regular | 22pt | 正文 |
| Callout | 16pt | Regular | 21pt | 次要正文 |
| Footnote | 13pt | Regular | 18pt | 注释说明 |
| Caption 1 | 12pt | Regular | 16pt | 标签、时间戳 |

---

## 📄 未实现页面详细规范

### 🎯 P0 优先级页面

---

#### 1.1 SplashView (启动页)

**用途**: 应用冷启动时的品牌展示页面

**视觉风格**:
- 全屏沉浸式设计
- 背景：纯白（#FFFFFF）
- 中心元素：品牌 Logo + App 名称
- 无导航栏、无其他UI元素

**布局结构**:

```
┌─────────────────────┐
│                     │
│                     │
│      [App Logo]     │  ← 120pt × 120pt，圆角 28pt
│     「纸条作文AI」    │  ← Large Title (34pt Bold)
│    Zhitiao Writing  │  ← Caption 1 (12pt Regular, Text Tertiary)
│                     │
│                     │
│    Loading...       │  ← iOS Native Spinner (20pt, Brand Primary)
│                     │
└─────────────────────┘
```

**关键元素**:

1. **Logo 容器** (居中)
   - Size: 120pt × 120pt
   - Corner Radius: 28pt
   - Background: 渐变（Brand Primary → Brand Accent, 135deg）
   - Shadow: Large
   - Content: "纸" 字（白色，64pt，SF Pro Rounded Bold）

2. **App 名称** (Logo 下方 24pt)
   - Text: "纸条作文AI"
   - Style: Large Title (34pt Bold)
   - Color: Text Primary
   - Alignment: Center

3. **英文副标题** (名称下方 8pt)
   - Text: "Zhitiao Writing AI"
   - Style: Caption 1 (12pt Regular)
   - Color: Text Tertiary
   - Alignment: Center

4. **加载指示器** (底部 40pt)
   - Type: iOS Native UIActivityIndicator
   - Size: 20pt
   - Color: Brand Primary
   - Alignment: Center

**动画**（可选）:
- Logo 淡入：opacity 0 → 1，duration 0.8s，ease-out
- 名称淡入：延迟 0.3s，opacity 0 → 1，duration 0.6s

**响应式**:
- 所有尺寸：布局相同，垂直居中
- iPhone SE: Logo 缩小至 100pt
- iPhone Max: Logo 放大至 140pt

**代码参考**: `Views/SplashView.swift` (待实现)

---

#### 1.2 OnboardingView (首次引导)

**用途**: 首次安装后的引导页，介绍核心功能和隐私政策

**导航栏**: 无

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│   [Page Indicator]  │  ← 3个点，当前页高亮
│                     │
│   [Feature Image]   │  ← 插画，200pt 高度
│                     │
│   「功能标题」        │  ← Title 1 (28pt Bold)
│   功能描述文字...     │  ← Body (17pt Regular)
│                     │
│   [隐私政策勾选框]    │
│                     │
│   [开始使用按钮]      │  ← Primary Button
│                     │
└─────────────────────┘
```

**分页内容** (3页轮播):

**Page 1: 名句学习**
- Icon: 📚 (或插画：书本+名句)
- Title: "海量名句库"
- Description: "精选古诗文名句，涵盖小学到高中全年级，每句都有详细背景故事和适用场景"

**Page 2: AI生成**
- Icon: ✨ (或插画：AI魔法棒)
- Title: "AI智能生成"
- Description: "根据你的选择，AI帮你生成个性化段落，让作文更有深度和文采"

**Page 3: 练习巩固**
- Icon: 🎯 (或插画：靶心+箭)
- Title: "回忆练习"
- Description: "通过互动练习巩固记忆，让好句子真正成为你的写作素材"

**关键元素**:

1. **Page Indicator** (顶部 20pt)
   - Type: 3个圆点，8pt 直径
   - Active: Brand Primary, 12pt 直径
   - Inactive: Background Tertiary
   - Spacing: 8pt
   - Alignment: Center

2. **Feature Image** (Page Indicator 下方 32pt)
   - Size: 200pt 高度，宽度自适应
   - Style: 插画风格（简洁、年轻、彩色）
   - Placeholder: 使用 SF Symbols 大图标（如 book.fill, sparkles, target）

3. **Title** (Image 下方 24pt)
   - Style: Title 1 (28pt Bold)
   - Color: Text Primary
   - Alignment: Center

4. **Description** (Title 下方 12pt)
   - Style: Body (17pt Regular)
   - Color: Text Secondary
   - Line Height: 1.6
   - Alignment: Center
   - Max Width: 280pt

5. **隐私政策勾选** (仅第3页，Description 下方 32pt)
   - Checkbox: 20pt × 20pt，圆角 6pt
   - Label: "我已阅读并同意《隐私政策》和《用户协议》"
   - Link: "隐私政策" 和 "用户协议" 可点击，颜色 Brand Primary
   - Style: Callout (16pt Regular)

6. **开始使用按钮** (仅第3页，底部固定区域)
   - Variant: Primary Button
   - Label: "开始使用"
   - Full Width: Yes
   - Disabled: 未勾选隐私政策时禁用（opacity 0.4）

**交互**:
- 左右滑动切换页面
- 第3页勾选隐私政策后，按钮启用
- 点击"开始使用"进入邮箱登录页

**响应式**:
- iPhone SE: Image 高度缩小至 160pt，padding 减小至 12pt
- iPhone Max: Image 高度增加至 240pt

**代码参考**: `Views/Onboarding/OnboardingView.swift` (待实现)

---

#### 2.1 AuthEmailView (邮箱输入页)

**用途**: 用户使用邮箱登录/注册

**导航栏**:
- Style: Inline
- Left Item: 无（首次登录）或 Back（从设置进入）
- Title: "登录 / 注册"

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│  ← 登录 / 注册       │  ← Navigation Bar
│                     │
│   [App Icon]        │  ← 64pt Logo
│   欢迎来到纸条作文AI  │  ← Title 2
│                     │
│   [邮箱输入框]       │  ← TextField
│   输入你的邮箱地址    │  ← Placeholder
│                     │
│   [继续按钮]         │  ← Primary Button
│                     │
│   ─────或─────      │  ← Divider
│                     │
│   [微信登录按钮]     │  ← V2.0 功能，灰色禁用
│   [Apple ID登录]    │  ← V2.0 功能，灰色禁用
│                     │
│   阅读并同意用户协议  │  ← Caption 1, 底部
└─────────────────────┘
```

**关键元素**:

1. **Logo + 欢迎文案** (顶部 40pt)
   - Logo: 64pt × 64pt，圆角 16pt，渐变背景
   - Title: "欢迎来到纸条作文AI" (Title 2, 22pt Bold)
   - Spacing: 16pt between logo and title
   - Alignment: Center

2. **邮箱输入框** (欢迎文案下方 32pt)
   - Type: TextField variant "email"
   - Placeholder: "输入你的邮箱地址"
   - Left Icon: SF Symbol `envelope.fill` (20pt, Text Tertiary)
   - Keyboard Type: Email Address
   - Auto-capitalization: None
   - Clear Button: When editing
   - Height: 50pt
   - Corner Radius: 12pt
   - Background: Background Secondary
   - Border: 1pt, Background Tertiary (default) / Brand Primary (focused)

3. **继续按钮** (输入框下方 20pt)
   - Variant: Primary Button
   - Label: "继续"
   - Full Width: Yes
   - Disabled: 邮箱为空或格式不正确（opacity 0.4）
   - Validation: 实时验证邮箱格式（正则表达式）

4. **分隔线** (按钮下方 24pt)
   - Style: 横线 + 文字 "或"
   - Line: 1pt, Background Tertiary
   - Text: "或" (Caption 1, Text Tertiary)
   - Layout: 线条占据两侧，文字居中

5. **第三方登录按钮** (分隔线下方 16pt)
   - **微信登录**:
     - Variant: Secondary Button (灰色描边，V1.0 禁用)
     - Icon: 微信 Logo (绿色)
     - Label: "微信登录"
     - Disabled: Yes (V2.0 功能)
   - **Apple ID 登录**:
     - Variant: Ghost Button (黑色背景，白色文字，V1.0 禁用)
     - Icon: Apple Logo
     - Label: "使用 Apple ID 登录"
     - Disabled: Yes (V2.0 功能)
   - Spacing: 12pt between buttons

6. **用户协议提示** (底部 16pt + safe area)
   - Text: "继续即代表你同意《用户协议》和《隐私政策》"
   - Style: Caption 1 (12pt Regular)
   - Color: Text Tertiary
   - Links: "用户协议" 和 "隐私政策" 可点击，颜色 Brand Primary
   - Alignment: Center

**交互**:
- 输入邮箱后，实时验证格式
- 格式正确 → 按钮启用 → 点击发送验证码 → 跳转到 AuthVerifyCodeView
- 格式错误 → 显示红色错误提示（TextField 下方）

**错误状态**:
- 邮箱格式错误: "请输入正确的邮箱格式"
- 网络错误: "网络连接失败，请重试"
- 服务器错误: "服务暂时不可用，请稍后再试"

**响应式**:
- iPhone SE: Logo 缩小至 48pt，垂直间距减小
- iPhone Max: Logo 保持 64pt，增加顶部 padding

**代码参考**: `Views/Auth/AuthEmailView.swift` (待实现)

---

#### 2.2 AuthVerifyCodeView (验证码输入页)

**用途**: 用户输入邮箱验证码完成登录/注册

**导航栏**:
- Style: Inline
- Left Item: Back button (返回邮箱输入页)
- Title: "验证邮箱"

**布局结构**:

```
┌─────────────────────┐
│  ← 验证邮箱          │  ← Navigation Bar
│                     │
│   验证码已发送至      │  ← Body, Text Secondary
│   user@email.com    │  ← Body, Text Primary
│                     │
│   [6位验证码输入框]   │  ← 6个独立格子
│   [■][■][■][■][■][■] │
│                     │
│   60s 后可重新发送   │  ← Callout, Text Tertiary
│                     │
│   [继续按钮]         │  ← Primary Button
│                     │
└─────────────────────┘
```

**关键元素**:

1. **提示文案** (顶部 32pt)
   - Line 1: "验证码已发送至" (Body, Text Secondary)
   - Line 2: 用户邮箱（Body, Text Primary, 可复制）
   - Spacing: 4pt between lines
   - Alignment: Center

2. **验证码输入框** (提示文案下方 32pt)
   - Type: 6个独立的 TextField（OTP 样式）
   - Size: 每个 48pt × 56pt
   - Spacing: 8pt between boxes
   - Style:
     - Empty: Background Secondary, border 1pt Background Tertiary
     - Filled: Background Primary, border 2pt Brand Primary
     - Error: Background Primary, border 2pt Error
   - Corner Radius: 12pt
   - Font: Title 1 (28pt Bold, 数字等宽)
   - Auto-focus: 自动聚焦到第一个空格
   - Auto-advance: 输入后自动跳转到下一个格子
   - Paste: 支持粘贴6位验证码（自动分配到6个格子）

3. **重发倒计时** (验证码输入框下方 16pt)
   - **倒计时中**:
     - Text: "60s 后可重新发送"
     - Style: Callout (16pt Regular)
     - Color: Text Tertiary
     - Countdown: 60s → 59s → ... → 0s
   - **可重发**:
     - Text: "重新发送验证码" (可点击)
     - Style: Callout (16pt Regular)
     - Color: Brand Primary
     - Interaction: 点击后重新发送，重置倒计时

4. **继续按钮** (底部固定区域)
   - Variant: Primary Button
   - Label: "继续"
   - Full Width: Yes
   - Disabled: 验证码未填满6位（opacity 0.4）
   - Auto-submit: 填满6位后自动提交验证

**交互流程**:
1. 页面加载 → 自动聚焦第一个输入框
2. 用户输入6位验证码 → 按钮启用
3. 点击"继续"或自动提交 → 验证验证码
4. 验证成功 → 跳转到 AuthGradeView（首次注册）或 MainTabView（已注册）
5. 验证失败 → 输入框边框变红 + 震动反馈 + Toast 提示 "验证码错误"

**错误状态**:
- 验证码错误: 输入框红色边框 + Toast "验证码错误，请重试"
- 验证码过期: Toast "验证码已过期，请重新发送"
- 网络错误: Toast "网络连接失败，请重试"

**响应式**:
- iPhone SE: 验证码格子缩小至 44pt × 52pt，间距 6pt
- iPhone Max: 验证码格子保持 48pt × 56pt

**代码参考**: `Views/Auth/AuthVerifyCodeView.swift` (待实现)

---

#### 2.3 AuthGradeView (年级选择页)

**用途**: 首次注册用户选择年级（用于个性化内容推荐）

**导航栏**:
- Style: Inline
- Left Item: 无（不可返回，必须完成）
- Title: "选择年级"

**布局结构**:

```
┌─────────────────────┐
│    选择年级          │  ← Navigation Bar
│                     │
│   欢迎加入纸条作文AI  │  ← Title 2
│   选择你的年级，我们将 │  ← Body, Text Secondary
│   为你推荐合适的内容  │
│                     │
│   [小学] [初中] [高中] │  ← FilterChip 样式按钮
│                     │
│   小学               │  ← Caption 1, Text Tertiary
│   1年级 2年级 ... 6年级│  ← 年级选择器（横向滚动）
│                     │
│   [继续按钮]         │  ← Primary Button
│                     │
│   [跳过]            │  ← Tertiary Button
└─────────────────────┘
```

**关键元素**:

1. **欢迎文案** (顶部 32pt)
   - Title: "欢迎加入纸条作文AI" (Title 2, 22pt Bold, Text Primary)
   - Subtitle: "选择你的年级，我们将为你推荐合适的内容" (Body, 17pt Regular, Text Secondary)
   - Line Height: 1.5
   - Alignment: Center

2. **阶段选择器** (文案下方 32pt)
   - Type: 3个 FilterChip 按钮（小学/初中/高中）
   - Layout: 水平排列，间距 12pt
   - Alignment: Center
   - **FilterChip 样式**:
     - Inactive: Background Secondary, Text Secondary, border 1pt Background Tertiary
     - Active: Background Brand Primary 10% opacity, Text Brand Primary, border 2pt Brand Primary
     - Size: 80pt × 40pt
     - Corner Radius: 20pt
     - Font: Callout (16pt Semibold)

3. **年级选择器** (阶段选择器下方 24pt)
   - Label: 当前阶段名称（如 "小学"）(Caption 1, Text Tertiary)
   - Type: 横向滚动的年级按钮
   - **年级按钮**:
     - Options: 
       - 小学: 1年级, 2年级, ..., 6年级
       - 初中: 初一, 初二, 初三
       - 高中: 高一, 高二, 高三
     - Style: 圆形按钮，56pt 直径
     - Inactive: Background Secondary, Text Secondary
     - Active: Background Brand Primary, Text White
     - Font: Body (17pt Semibold)
     - Spacing: 12pt between buttons
     - Scroll: 可横向滚动，默认选中第一个

4. **继续按钮** (底部固定区域，上方 16pt)
   - Variant: Primary Button
   - Label: "继续"
   - Full Width: Yes
   - Disabled: 未选择年级（opacity 0.4）

5. **跳过按钮** (继续按钮下方 12pt)
   - Variant: Tertiary Button
   - Label: "跳过"
   - Full Width: No (居中)
   - Action: 点击后跳过年级选择，进入 MainTabView（默认设置为"初中"）

**交互流程**:
1. 默认选中 "初中" 阶段 + "初一" 年级
2. 点击阶段 → 切换年级列表
3. 点击年级 → 高亮选中
4. 点击"继续" → 保存用户年级 → 跳转到 MainTabView
5. 点击"跳过" → 使用默认年级 → 跳转到 MainTabView

**动画** (v2.1):
- 阶段切换时，年级列表淡入淡出（duration 0.3s）
- 年级选中时，按钮缩放效果（scale 0.9 → 1.1 → 1.0）

**响应式**:
- iPhone SE: 年级按钮缩小至 48pt 直径
- iPhone Max: 年级按钮保持 56pt 直径

**代码参考**: `Views/Auth/AuthGradeView.swift` (待实现)

---

#### 3.3 QuoteSearchView (名句搜索页)

**用途**: 用户搜索特定名句、作者或主题

**导航栏**:
- Style: Large Title, translucent
- Left Item: Back button
- Title: "搜索名句"
- Right Item: 无

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│  ← 搜索名句          │  ← Navigation Bar
│                     │
│  [搜索框]           │  ← TextField with search icon
│  🔍 搜索名句、作者... │
│                     │
│  热门搜索            │  ← Title 3
│  [李白] [苏轼] [励志] │  ← Tags (3-5个)
│                     │
│  搜索历史            │  ← Title 3 + "清空"按钮
│  「天生我材」 ✕      │  ← 历史记录（最多5条）
│  「苏轼」 ✕          │
│                     │
│  搜索结果 (12条)     │  ← Title 3 + 数量
│  [QuoteCard]        │  ← 搜索结果列表
│  [QuoteCard]        │
│  ...                │
└─────────────────────┘
```

**关键元素**:

1. **搜索框** (Navigation Bar 下方 12pt)
   - Type: TextField variant "search"
   - Placeholder: "搜索名句、作者或主题..."
   - Left Icon: SF Symbol `magnifyingglass` (18pt, Text Tertiary)
   - Right Icon: SF Symbol `xmark.circle.fill` (清除按钮，输入时显示)
   - Height: 44pt
   - Corner Radius: 12pt
   - Background: Background Secondary
   - Auto-focus: 页面加载时自动聚焦
   - Cancel Button: iOS 原生 "取消" 按钮（聚焦时显示）

2. **热门搜索** (搜索框下方 20pt，仅无输入时显示)
   - Header: "热门搜索" (Title 3, 20pt Semibold, Text Primary)
   - Tags: 3-5个热门标签，横向排列，可换行
   - **Tag 样式**:
     - Background: Background Secondary
     - Text: Text Secondary
     - Font: Callout (16pt Regular)
     - Padding: 8pt 16pt
     - Corner Radius: 16pt
     - Spacing: 8pt
   - Examples: "李白", "苏轼", "励志", "人生哲理", "自然"
   - Interaction: 点击 Tag → 自动填入搜索框并触发搜索

3. **搜索历史** (热门搜索下方 24pt，仅有历史记录时显示)
   - Header:
     - Left: "搜索历史" (Title 3, Text Primary)
     - Right: "清空" (Callout, Brand Primary, 可点击)
   - List: 最多显示5条历史记录
   - **历史记录项**:
     - Layout: 横向布局（文字 + 删除按钮）
     - Text: 搜索关键词（Body, Text Primary）
     - Icon: SF Symbol `xmark` (16pt, Text Tertiary, 右侧)
     - Height: 44pt
     - Divider: 1pt line, Background Tertiary
     - Interaction: 
       - 点击文字 → 自动填入搜索框并触发搜索
       - 点击 ✕ → 删除该历史记录

4. **搜索结果** (搜索后显示)
   - Header: "搜索结果 (12条)" (Title 3, Text Primary)
   - List: QuoteCard 列表（复用已实现的 QuoteCard 组件）
   - Empty State: 
     - Illustration: SF Symbol `magnifyingglass` (64pt, Text Tertiary)
     - Title: "未找到相关名句" (Title 3, Text Secondary)
     - Description: "试试其他关键词" (Body, Text Tertiary)

5. **搜索逻辑**:
   - 实时搜索：输入 > 2个字符后，延迟 300ms 触发搜索
   - 搜索范围：名句内容、作者、朝代、主题、分类
   - 结果排序：相关度优先（精确匹配 > 部分匹配 > 模糊匹配）
   - 高亮匹配：搜索关键词在结果中高亮显示（Brand Primary 颜色）

**状态管理**:
- **Default**: 显示热门搜索 + 搜索历史
- **Searching**: 显示加载状态（iOS Native Spinner）
- **Results**: 显示搜索结果列表
- **Empty**: 显示空状态插画

**交互流程**:
1. 页面加载 → 搜索框自动聚焦 → 键盘弹出
2. 用户输入 → 实时搜索 → 显示结果
3. 点击 QuoteCard → 进入 QuoteDetailView
4. 点击"取消" → 返回 QuoteListView

**响应式**:
- 所有尺寸: 布局一致
- iPhone SE: Tag 字号缩小至 14pt

**代码参考**: `Views/Quote/QuoteSearchView.swift` (待实现)

---

#### 9.4 MainTabView (主标签栏)

**用途**: 应用主导航，底部 Tab Bar

**布局结构**:

```
┌─────────────────────┐
│                     │
│   [当前选中的页面]   │  ← ContentView
│                     │
│                     │
│                     │
├─────────────────────┤
│ 📚   ✨   👤        │  ← Tab Bar (3个Tab)
│ 名句  练习  我的     │
└─────────────────────┘
```

**Tab 配置**:

| Tab | Icon | Icon (Active) | Label | 目标页面 |
|-----|------|---------------|-------|---------|
| Tab 1 | SF Symbol `book` | `book.fill` | 名句 | QuoteListView (3.1) |
| Tab 2 | SF Symbol `brain.head.profile` | `brain.head.profile` (filled) | 练习 | PracticeIntroView (6.1) |
| Tab 3 | SF Symbol `person.crop.circle` | `person.crop.circle.fill` | 我的 | SettingsView (8.1) |

**关键元素**:

1. **Tab Bar 容器**
   - Position: Fixed bottom
   - Height: 49pt + safe area bottom
   - Background: White (or Background Primary)
   - Border Top: 0.5pt, Background Tertiary
   - Shadow: Ultra-thin shadow (0 -1px 3px rgba(0,0,0,0.05))
   - Blur: 使用 iOS 原生 `.ultraThinMaterial` 毛玻璃效果

2. **Tab Item**
   - Layout: 垂直布局（Icon + Label）
   - Icon Size: 24pt
   - Label Font: Caption 1 (12pt Regular)
   - Spacing: 4pt between icon and label
   - **Inactive State**:
     - Icon Color: Text Tertiary (#999999)
     - Label Color: Text Tertiary
   - **Active State**:
     - Icon Color: Brand Primary (#AB1D22)
     - Label Color: Brand Primary
     - Animation: Icon 缩放效果（scale 1.0 → 1.2 → 1.0, duration 0.3s）

3. **Badge**（未读数量，V2.0 可选）
   - Position: Icon 右上角
   - Size: 16pt 直径（数字 ≤ 9）或 auto width（数字 > 9）
   - Background: Error (#FF3B30)
   - Text: White, Caption 1 (12pt Bold)
   - Border: 2pt White
   - Corner Radius: 8pt
   - Example: 显示未读通知数量

**交互**:
- 点击 Tab → 切换页面 → Icon 和 Label 变为 Active 状态
- 当前 Tab 再次点击 → 滚动到页面顶部（ScrollView.scrollTo）
- 切换动画: Fade transition (duration 0.2s)

**响应式**:
- 所有尺寸: Tab Bar 高度一致（49pt + safe area）
- iPhone SE: Icon 缩小至 22pt
- iPhone Max: 保持 24pt

**无障碍**:
- 每个 Tab 设置 VoiceOver Label（如 "名句库"、"练习中心"、"个人设置"）
- 当前选中 Tab 设置 `.accessibilityTraits(.isSelected)`

**代码参考**: `Views/MainTabView.swift` (待实现)

---

### 📌 P1 优先级页面

---

#### 4.2 SelectionProgressView (选择进度回顾)

**用途**: 显示用户在选择流程中的历史记录和进度统计

**导航栏**:
- Style: Large Title, translucent
- Left Item: Back button
- Title: "选择记录"

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│  ← 选择记录          │  ← Navigation Bar
│                     │
│   本周统计           │  ← Title 3
│   [统计卡片]         │  ← 3个指标卡片（横向）
│   12次  18个选项 8个名句│
│                     │
│   最近记录           │  ← Title 3
│   [记录卡片]         │  ← 历史记录列表
│   李白《将进酒》      │
│   情感基调: 温暖积极   │
│   2小时前            │
│   ──────            │
│   [记录卡片]         │
│   ...               │
└─────────────────────┘
```

**关键元素**:

1. **本周统计卡片** (Navigation Bar 下方 16pt)
   - Header: "本周统计" (Title 3, Text Primary)
   - Layout: 3个统计指标，横向排列
   - **统计指标卡片**:
     - Size: 等宽，高度 80pt
     - Background: Gradient (Brand Primary 5% → Brand Accent 5%, 135deg)
     - Corner Radius: 16pt
     - Padding: 12pt
     - Layout: 垂直布局（数值 + 标签）
     - **数值**:
       - Style: Title 1 (28pt Bold)
       - Color: Brand Primary
     - **标签**:
       - Style: Caption 1 (12pt Regular)
       - Color: Text Secondary
   - **指标内容**:
     - 指标1: "12 次" / "本周选择"
     - 指标2: "18 个" / "累计选项"
     - 指标3: "8 句" / "学习名句"

2. **最近记录列表** (统计卡片下方 24pt)
   - Header: "最近记录" (Title 3, Text Primary)
   - List: 最近20条选择记录
   - **记录卡片**:
     - Background: White
     - Corner Radius: 16pt
     - Shadow: Small
     - Padding: 16pt
     - Divider: 1pt, Background Tertiary (between items)
     - **内容**:
       - **Quote Preview** (第1行):
         - Text: 名句前10字 + "..." (Body, Text Primary)
         - Author: 作者名（如 "李白《将进酒》"）
       - **Selections** (第2-4行):
         - Format: "维度: 选项"
         - Examples: 
           - "情感基调: 温暖积极"
           - "写作角度: 个人成长"
           - "表达方式: 叙述为主"
         - Style: Callout (16pt Regular)
         - Color: Text Secondary
       - **Timestamp** (第5行):
         - Text: 相对时间（如 "2小时前", "昨天", "3天前"）
         - Style: Caption 1 (12pt Regular)
         - Color: Text Tertiary
     - **Interaction**:
       - 点击卡片 → 查看该名句的 QuoteDetailView
       - 长按卡片 → 删除记录（弹出确认 Alert）

3. **空状态**（无记录时）:
   - Illustration: SF Symbol `clock.arrow.circlepath` (64pt, Text Tertiary)
   - Title: "还没有选择记录" (Title 3, Text Secondary)
   - Description: "开始学习名句，记录会自动保存在这里" (Body, Text Tertiary)
   - Button: "去学习" (Primary Button) → 跳转到 QuoteListView

**数据来源**:
- 本地存储（Core Data 或 UserDefaults）
- 字段: quoteId, selections (JSON), timestamp

**响应式**:
- iPhone SE: 统计卡片垂直堆叠（1列）
- iPhone Standard/Max: 统计卡片横向排列（3列）

**代码参考**: `Views/Selection/SelectionProgressView.swift` (待实现)

---

#### 6.1 PracticeIntroView (练习准备页)

**完整规范已在 figmamake.md 第 1296-1360 行**，此处简化摘要：

**用途**: 介绍练习规则，准备开始练习

**核心元素**:
- Hero Icon: `brain.head.profile` (80pt, Brand Primary)
- Title: "回忆练习"
- Practice Info Card: 显示生成段落的前2行预览 + 字数
- Rules Section: 4条规则（编号列表）
- Scoring Preview: 4个评分指标（2×2网格）
- Bottom Button: "开始练习" (Primary Button)

**交互**: 点击"开始练习" → 跳转到 PracticeSessionView

**代码参考**: `Views/Practice/PracticeIntroView.swift` (待实现)

---

#### 6.2 PracticeSessionView (练习进行页)

**完整规范已在 figmamake.md 第 1362-1438 行**，此处简化摘要：

**用途**: 回忆练习主界面，用户选择最接近原文的选项

**核心元素**:
- Progress Bar: 当前进度（如 "3/8"）
- Unit Display: 显示当前单元的文本（挖空部分用 `____` 表示）
- Options: 4个选项按钮（单选）
- Bottom Button: "下一题" / "完成练习"

**交互流程**:
1. 显示第1个单元 → 用户选择选项
2. 点击"下一题" → 记录选择 → 显示第2个单元
3. 重复直到最后一个单元
4. 点击"完成练习" → 提交答案 → 跳转到 PracticeResultView

**代码参考**: `Views/Practice/PracticeSessionView.swift` (待实现)

---

#### 6.3 PracticeResultView (练习结果页)

**完整规范已在 figmamake.md 第 1440-1533 行**，此处简化摘要：

**用途**: 显示练习结果、评分、错误回顾

**核心元素**:
- Overall Score: 综合得分（CircularProgress，120pt）
- Dimension Scores: 4个维度评分（准确率/质量分/速度分/综合分）
- Error Review: 错误的单元回顾（可展开）
- Bottom Buttons: "重新练习" / "继续学习"

**触发条件**:
- 如果综合得分 ≥ 80 且经验值满足 → 触发 LevelUpModal (7.1)

**代码参考**: `Views/Practice/PracticeResultView.swift` (待实现)

---

#### 8.1 SettingsView (设置页)

**完整规范已在 figmamake.md 第 1613-1637 行**，此处扩展版本：

**用途**: 应用设置和用户账户管理

**导航栏**:
- Style: Large Title
- Title: "设置"

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│   设置               │  ← Navigation Bar
│                     │
│   [用户信息卡片]     │
│   user@email.com    │
│   初二 | 学习3天      │
│                     │
│   ──────────        │
│                     │
│   通用               │  ← Section Header
│   年级设置     >     │  ← List Item
│   数据统计     >     │  ← List Item (跳转 ProfileStatsView)
│                     │
│   ──────────        │
│                     │
│   账户               │  ← Section Header
│   退出登录           │  ← List Item (红色)
│                     │
└─────────────────────┘
```

**关键元素**:

1. **用户信息卡片** (顶部 16pt)
   - Background: Gradient (Brand Primary 5% → Brand Accent 5%)
   - Corner Radius: 20pt
   - Padding: 20pt
   - Shadow: Medium
   - **内容**:
     - Avatar: 64pt 圆形，渐变背景，显示邮箱首字母
     - Email: 用户邮箱（Body, Text Primary）
     - Metadata: "初二 | 学习3天" (Caption 1, Text Secondary)
     - Divider: " | " separator

2. **Section: 通用**
   - Header: "通用" (Caption 1, Text Tertiary, uppercase)
   - **年级设置**:
     - Label: "年级设置"
     - Value: 当前年级（如 "初二"）(Text Secondary)
     - Icon: Chevron right
     - Action: 弹出年级选择 Sheet（复用 AuthGradeView 逻辑）
   - **数据统计**:
     - Label: "数据统计"
     - Icon: Chevron right
     - Action: 跳转到 ProfileStatsView (8.2)

3. **Section: 账户**
   - **退出登录**:
     - Label: "退出登录" (Error color, #FF3B30)
     - Icon: 无
     - Action: 弹出确认 Alert → 清除本地数据 → 跳转到 AuthEmailView

**List Item 样式**:
- Height: 50pt
- Background: White
- Divider: 1pt, Background Tertiary
- Padding: 16pt horizontal
- Icon: Chevron right (16pt, Text Tertiary)

**响应式**:
- 所有尺寸: 布局一致

**代码参考**: `Views/Settings/SettingsView.swift` (待实现)

---

#### 8.2 ProfileStatsView (数据统计页)

**完整规范已在 figmamake.md 第 1639-1682 行**，此处扩展版本：

**用途**: 显示用户学习数据统计（V2.0 功能）

**导航栏**:
- Style: Inline
- Left Item: Back button
- Title: "数据统计"

**布局结构** (垂直滚动):

```
┌─────────────────────┐
│  ← 数据统计          │  ← Navigation Bar
│                     │
│   [等级卡片]         │
│   Lv.5 知识探索者    │
│   经验: 480/500      │
│   [进度条]           │
│                     │
│   学习数据           │  ← Title 3
│   [数据网格]         │  ← 2×2 Grid
│   12 | 8 | 45 | 96% │
│                     │
│   学习日历           │  ← Title 3
│   [Calendar Heatmap]│  ← 365天热力图
│   连续学习 7 天      │
│                     │
└─────────────────────┘
```

**关键元素**:

1. **等级卡片** (顶部 16pt)
   - Background: Gradient (Brand Primary → Brand Accent, 135deg)
   - Corner Radius: 20pt
   - Shadow: Large
   - Padding: 24pt
   - **内容**:
     - Level: "Lv.5" (Title 1, White, Bold)
     - Title: "知识探索者" (Body, White)
     - XP: "经验: 480/500" (Callout, White 80% opacity)
     - Progress Bar: 
       - Background: White 20% opacity
       - Fill: White
       - Height: 6pt
       - Corner Radius: 3pt
       - Progress: 480/500 = 96%

2. **学习数据网格** (等级卡片下方 24pt)
   - Header: "学习数据" (Title 3, Text Primary)
   - Layout: 2×2 Grid, 间距 12pt
   - **数据卡片**:
     - Size: 等宽等高
     - Background: Background Secondary
     - Corner Radius: 16pt
     - Padding: 16pt
     - Layout: 垂直布局（数值 + 标签）
     - **数值**: Title 1 (28pt Bold, Brand Primary)
     - **标签**: Caption 1 (12pt Regular, Text Secondary)
   - **指标内容**:
     - 指标1: "12 句" / "累计学习"
     - 指标2: "8 篇" / "生成段落"
     - 指标3: "45 次" / "练习次数"
     - 指标4: "96%" / "平均正确率"

3. **学习日历** (数据网格下方 24pt)
   - Header: "学习日历" (Title 3, Text Primary)
   - Subtitle: "连续学习 7 天" (Caption 1, Brand Accent)
   - **Calendar Heatmap** (V2.0 功能):
     - Type: GitHub-style contribution graph
     - Range: 最近365天
     - Cell Size: 12pt × 12pt
     - Cell Spacing: 2pt
     - Colors:
       - 0 days: Background Tertiary
       - 1-2 days: Brand Primary 20%
       - 3-5 days: Brand Primary 50%
       - 6+ days: Brand Primary 100%
     - Interaction: 点击某天 → 显示当天学习详情（Toast）

**V2.0 功能标注**:
- 学习日历为 V2.0 功能
- V1.0 可显示简化版（仅显示连续天数文字）

**响应式**:
- iPhone SE: 数据卡片2×2布局，卡片缩小
- iPhone Max: 数据卡片可扩展为4×1布局

**代码参考**: `Views/Settings/ProfileStatsView.swift` (待实现)

---

### 🔧 P2 优先级页面

---

#### 7.1 LevelUpModal (升级弹窗)

**完整规范已在 figmamake.md 第 1537-1609 行**，此处简化摘要：

**用途**: 庆祝用户升级

**Modal 样式**:
- Presentation: Center modal
- Size: 320pt × auto
- Background: White
- Corner Radius: 24pt
- Shadow: Large
- Backdrop: rgba(0, 0, 0, 0.5) + blur

**核心元素**:
- Confetti Background: 30-40个彩色纸屑（v2.1）
- Level Badge: "Lv.6" (80pt 圆形徽章)
- Congrats Text: "恭喜升级！"
- New Title: "知识追求者"
- XP Bar: 新等级进度
- Dismiss Button: "继续" (Primary Button)

**动画**:
- 弹窗: 缩放 + 弹跳动画（scale 0.8 → 1.1 → 1.0）
- 纸屑: 从顶部落下，带重力和旋转

**代码参考**: `Components/LevelUpModal.swift` (待实现)

---

#### 9.1 ErrorView (通用错误页)

**完整规范已在 figmamake.md 第 1686-1750 行**，此处简化摘要：

**用途**: 显示应用错误（如 API 失败、数据加载错误）

**核心元素**:
- Error Icon: SF Symbol `exclamationmark.triangle` (64pt, Error color)
- Error Title: "出错了" (Title 2, Text Primary)
- Error Message: 具体错误信息（Body, Text Secondary）
- Error Code: "错误码: E001" (Caption 1, Text Tertiary)
- Retry Button: "重试" (Primary Button)
- Back Button: "返回" (Secondary Button)

**错误类型**:
- 网络错误: 显示 NoConnectionView (9.2)
- 服务器错误: 显示 ErrorView + "服务暂时不可用"
- 数据错误: 显示 ErrorView + "数据加载失败"

**代码参考**: `Views/Universal/ErrorView.swift` (待实现)

---

#### 9.2 NoConnectionView (无网络页)

**完整规范已在 figmamake.md 第 1752-1785 行**，此处简化摘要：

**用途**: 显示无网络连接状态

**核心元素**:
- Icon: SF Symbol `wifi.slash` (64pt, Text Tertiary)
- Title: "网络连接失败" (Title 2, Text Secondary)
- Message: "请检查你的网络设置" (Body, Text Tertiary)
- Retry Button: "重新连接" (Primary Button)

**自动重试**:
- 每5秒自动检测网络状态
- 网络恢复 → 自动刷新页面

**代码参考**: `Views/Universal/NoConnectionView.swift` (待实现)

---

#### 9.3 LoadingView (通用加载页)

**完整规范已在 figmamake.md 第 1787-1822 行**，此处简化摘要：

**用途**: 显示全屏加载状态（如应用初始化）

**核心元素**:
- Loading Spinner: iOS Native UIActivityIndicator (32pt, Brand Primary)
- Loading Text: "加载中..." (Body, Text Secondary)
- 可选: Progress Bar (如大文件下载)

**使用场景**:
- 应用启动
- 大数据加载
- AI 生成过程（已有专用页面 GenerationView）

**代码参考**: `Views/Universal/LoadingView.swift` (待实现)

---

## 🎯 关键要求与注意事项

### 设计一致性要求

1. **Design Tokens 严格匹配**
   - 所有颜色、字体、圆角、阴影必须使用上述定义的 Token
   - 不要创建新的颜色值或字号

2. **组件复用**
   - 按钮使用 5 个标准变体（Primary/Secondary/Tertiary/Ghost/Icon）
   - 输入框使用 TextField 组件（email/password/search 变体）
   - 卡片使用 20pt 圆角（v2.1 年轻化）

3. **年轻化设计元素**
   - 大圆角: 20pt (卡片) / 28pt (大容器)
   - 微动效: 按压 scale 0.95，弹跳动画
   - 情感化: 升级时 confetti 动画，成功时星星爆炸

### 响应式设计要求

**三断点系统**:
- iPhone SE (320pt): 减小 padding，缩小图标，简化布局
- iPhone Standard (375pt): 默认设计
- iPhone Max (430pt): 增大间距，保持视觉舒适

**规则示例**:
```swift
// SwiftUI 示例
let cardPadding: CGFloat = {
    switch UIScreen.main.bounds.width {
    case ..<375: return 12  // SE
    case 375..<430: return 16  // Standard
    default: return 20  // Max
    }
}()
```

### iOS 平台特性要求

1. **Safe Area 适配**
   - 所有页面尊重 Safe Area（刘海、Home Indicator）
   - 底部按钮区域 = 16pt + safe area bottom

2. **Dynamic Type 支持**
   - 所有文本支持系统字号调整
   - 最小字号不低于 12pt，最大不超过 40pt

3. **VoiceOver 无障碍**
   - 所有交互元素设置 accessibility label
   - 装饰性图片设置 `.accessibilityHidden(true)`

4. **Dark Mode**（V2.0 功能）
   - V1.0 仅支持 Light Mode
   - 设计时预留 Dark Mode 颜色 Token

### 交互与动画要求

1. **微交互**（v2.1）
   - 按钮按压: `scale(0.95)`, duration 100ms
   - 列表项选中: 背景色淡入, duration 200ms
   - Toast 弹出: 从顶部滑入, duration 300ms

2. **页面转场**
   - Push: 右侧滑入（iOS 原生）
   - Modal: 从底部滑入 + 背景遮罩
   - Tab 切换: Fade transition, duration 200ms

3. **加载状态**
   - 列表加载: Skeleton loading (灰色占位)
   - 全屏加载: LoadingView + Spinner
   - 按钮加载: Spinner 替换文字 + disabled

### Mock 数据要求

**请为以下页面提供 Mock 数据**:
- 认证: 测试邮箱 `test@zhitiao.ai`, 验证码 `123456`
- 名句: 10-15条测试名句（包含作者、朝代、主题）
- 练习: 5-8个练习单元（每个4个选项）
- 统计: 模拟学习天数、经验值、练习次数

---

## 📤 输出要求

### 期望的 Figma Make 输出

1. **17 个完整页面设计稿**
   - 每个页面独立的 Frame
   - 命名规范: `1.1-SplashView`, `2.1-AuthEmailView`

2. **组件库**（如需要）
   - TextField (email/password/search 变体)
   - FilterChip
   - StatCard (统计卡片)
   - HistoryItem (历史记录项)

3. **响应式 Variants**（可选）
   - 为关键页面提供 SE/Standard/Max 三个尺寸变体

4. **交互原型**（可选）
   - 关键流程的点击原型（如认证流程、练习流程）

### 代码生成要求（如生成 React/Web 代码）

如果 Figma Make 生成 React/TypeScript 代码：
- 使用与第一次生成相同的技术栈（React 18 + Vite + Tailwind）
- 复用已生成的 Design Tokens (`globals.css`)
- 保持组件命名一致性

如果生成 SwiftUI 代码（优先）：
- 使用 SwiftUI 原生组件
- Design Tokens 定义在 `DesignTokens/` 目录
- 组件复用 `Components/` 目录中的已有组件
- 视图文件放在 `Views/` 对应模块目录

---

## 📚 参考资源

### 已生成页面参考

**请参考第一次生成的页面风格**:
- QuoteListView: 列表 + 搜索 + 筛选的布局模式
- QuoteDetailView: 详情页 + 底部固定按钮的模式
- SelectionView: 步骤式选择 + 进度指示器的模式
- GenerationResultView: 评分展示 + 内容卡片的模式

### Design System 文档

- **完整规范**: [figmamake.md](./figmamake.md)
- **首次生成结果**: `/Design Guidelines for iOS App/`
- **集成策略**: [docs/FIGMA_MAKE_INTEGRATION.md](./docs/FIGMA_MAKE_INTEGRATION.md)

---

## ✅ 生成检查清单

**请确保生成的设计稿满足以下条件**:

### 视觉一致性
- [ ] 所有颜色值匹配 Design Tokens（#AB1D22, #FAFAFA 等）
- [ ] 卡片圆角统一为 20pt（v2.1 年轻化）
- [ ] 阴影使用 Ultra-light 样式（5-12% opacity）
- [ ] 字体使用 SF Pro 系列
- [ ] 按钮使用 5 个标准变体

### 功能完整性
- [ ] 所有 17 个页面都已生成
- [ ] 每个页面包含所有必需元素（导航栏、内容区、按钮）
- [ ] 表单页面包含验证状态（default/focused/error）
- [ ] 列表页面包含空状态设计

### 交互细节
- [ ] 按钮有 pressed 状态（scale 0.95）
- [ ] 输入框有 focused 状态（边框高亮）
- [ ] 模态弹窗有背景遮罩
- [ ] 加载状态有 spinner 或骨架屏

### 响应式设计
- [ ] 关键页面有 SE/Standard/Max 三个尺寸变体
- [ ] 布局在不同尺寸下合理适配
- [ ] 文字大小在 SE 上仍可读

### 无障碍性
- [ ] 颜色对比度符合 WCAG AA（至少 4.5:1）
- [ ] 交互元素最小 44pt × 44pt
- [ ] 所有图标有文字标签

---

## 🎉 总结

本次 Figma Make 生成任务的目标是**补充首次遗漏的 17 个页面**，确保 V1.0 开发计划的 22 个页面全部覆盖。

**核心要求**:
1. 严格遵循 Design Tokens（100% 匹配）
2. 保持与已生成页面的视觉一致性
3. 实现所有 17 个页面的完整设计
4. 提供三尺寸响应式变体
5. 包含微交互和动画规范

**成功标准**:
- 设计师审核通过（视觉风格匹配）
- iOS 开发者确认可实施（技术可行）
- 用户测试反馈积极（年轻化、易用）

---

**文档版本**: 1.0  
**生成时间**: 2025-10-15  
**维护者**: 设计团队 + 技术团队  
**下次更新**: Figma Make 生成完成后（补充生成结果链接）

