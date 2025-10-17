# Figma Make Guidelines - 纸条作文AI (iOS)

**Version**: 2.1  
**Last Updated**: 2025-10-15  
**Platform**: iOS (SwiftUI)  
**Design Reference**: Instagram UI Kit + Apple Human Interface Guidelines

---

## System Guidelines

This document provides comprehensive design guidelines for Figma Make to generate UI designs that align with the 纸条作文AI iOS app. The app targets K-12 students (primarily middle and high school) to improve their writing skills through AI-powered learning.

### General Guidelines

**Target Audience**
- K-12 students, with emphasis on ages 12-18
- Gen Z aesthetic preferences: minimal, authentic, content-focused
- Chinese education context with modern digital expectations

**Design Philosophy**
- **Youthful Energy**: Create a sense of vitality and encouragement without being childish
- **Relaxed Atmosphere**: Learning should feel approachable, not stressful
- **Content First**: Design serves content; avoid decorative elements that distract from quotes and generated text
- **Growth Visible**: Make progress, achievements, and improvement tangible and rewarding

**Core Principles**
- Embrace negative space for breathing room
- Use micro-interactions to add personality
- Maintain high contrast for readability (students use apps in various lighting)
- Prioritize speed: every millisecond counts for perceived performance
- Design for one-handed use on standard iPhones

**Technical Constraints**
- iOS 14.0+ compatibility
- SwiftUI-native components
- Support Dynamic Type for accessibility
- VoiceOver compatible (all interactive elements must have labels)
- Respect safe areas (notch, Dynamic Island, home indicator)
- Responsive across iPhone SE, Standard (375pt), and Max (430pt) sizes

---

## Design Tokens

Design tokens are locked values that map directly to SwiftUI code in the existing prototype. Use these exact values for consistency.

### Color System

#### Primary Colors (Core Locked)
```
Brand Primary: #AB1D22
- Usage: Primary buttons, active states, key actions
- RGB: (171, 29, 34)
- Psychological: Passionate, confident, action-oriented
- Code: Color.brandPrimary

Brand Secondary: #004E89
- Usage: Information highlights, secondary emphasis
- RGB: (0, 78, 137)
- Code: Color.brandSecondary

Brand Accent: #F7B801
- Usage: Success moments, rewards, gamification highlights
- RGB: (247, 184, 1)
- Psychological: Warm, achievement, optimism
- Code: Color.brandAccent
```

#### Neutral Colors (Instagram Gray Scale)
```
Text Primary: #000000 (Black)
- Usage: Headlines, body text, primary content
- Code: Color.textPrimary

Text Secondary: #6E6E6E (Instagram Gray)
- Usage: Descriptions, metadata, supporting text
- Code: Color.textSecondary

Text Tertiary: #999999 (Light Gray)
- Usage: Placeholder text, disabled states, footnotes
- Code: Color.textTertiary

Background Primary: #FFFFFF (White)
- Usage: Main background, cards
- Code: Color.backgroundPrimary

Background Secondary: #FAFAFA (Off-White)
- Usage: Input fields, subtle containers
- Code: Color.backgroundSecondary

Background Tertiary: #F2F2F2 (Light Gray)
- Usage: Dividers, inactive elements, tertiary containers
- Code: Color.backgroundTertiary
```

#### Semantic Colors (v2.1 Enhancement)
```
Success: #34C759 (iOS Native Green)
- Usage: Correct answers, completion, positive feedback

Warning: #FF9500 (iOS Native Orange)
- Usage: Alerts, quota warnings, attention needed

Error: #FF3B30 (iOS Native Red)
- Usage: Validation errors, failed states

Info: #007AFF (iOS Native Blue)
- Usage: Tips, informational messages
```

### Typography System

All typography uses **SF Pro** (iOS system font) with Dynamic Type support.

#### Standard iOS Type Scale (Core Locked)
```
Large Title: 34pt Bold
- Usage: Page titles, major headings
- Code: .font(.largeTitle.bold())

Title 1: 28pt Regular
- Usage: Section headers

Title 2: 22pt Regular
- Usage: Card titles, subsection headers

Title 3: 20pt Semibold
- Usage: Emphasized subsections

Headline: 17pt Semibold
- Usage: Button labels, list headers
- Code: .font(.headline)

Body: 17pt Regular
- Usage: Main reading text, descriptions
- Code: .font(.body)

Callout: 16pt Regular
- Usage: Secondary body text

Subhead: 15pt Regular
- Usage: Supporting text, captions

Footnote: 13pt Regular
- Usage: Timestamps, metadata
- Code: .font(.footnote)

Caption 1: 12pt Regular
- Usage: Image captions, fine print
- Code: .font(.caption)
```

#### Custom Styles (Content-Specific, v2.1)
```
Quote Body: 18pt Medium
- Usage: Quote display in cards
- Line Height: 1.6 (28.8pt)
- Letter Spacing: -0.3pt
- Purpose: Enhance readability of classical Chinese quotes
- Code: Typography.quoteBody

Generated Text: 17pt Regular
- Usage: AI-generated paragraphs
- Line Height: 1.8 (30.6pt)
- Purpose: Comfortable long-form reading
- Code: Typography.generatedText

Score Label: 24pt SF Pro Rounded Bold
- Usage: Numeric scores, achievements
- Purpose: More playful and encouraging than standard SF Pro
- Code: Typography.scoreLabel
```

### Layout & Spacing

#### Grid System
```
Base Unit: 4pt
- All spacing should be multiples of 4

Content Padding:
- iPhone SE (320pt width): 12pt horizontal
- iPhone Standard (375pt): 16pt horizontal
- iPhone Max (430pt): 20pt horizontal

Vertical Rhythm:
- Card Spacing: 12pt
- Section Spacing: 24pt
- Major Section: 40pt

Safe Area Insets:
- Always respect .safeAreaInset() in SwiftUI
- Bottom buttons: safe area + 16pt additional padding
```

#### Corner Radius (v2.1 Enhancement - Youthful)
```
Small: 8pt
- Usage: Tags, chips, small buttons
- Code: Layout.cornerRadiusSmall

Medium: 12pt
- Usage: Standard buttons, input fields
- Code: Layout.cornerRadiusMedium

Large: 20pt (↑ increased from 16pt for youthful feel)
- Usage: Cards, major containers, QuoteCards
- Code: Layout.cornerRadiusLarge

XLarge: 28pt
- Usage: Modals, bottom sheets
- Code: Layout.cornerRadiusXLarge
```

#### Shadow System (Ultra-Light)
```
Shadow Small: 0 1px 3px rgba(0,0,0,0.05)
- Usage: Subtle elevation, tags
- Code: Shadow.sm

Shadow Medium: 0 2px 8px rgba(0,0,0,0.08)
- Usage: Cards, buttons (elevated state)
- Code: Shadow.md

Shadow Large: 0 4px 16px rgba(0,0,0,0.12)
- Usage: Modals, high-elevation components
- Code: Shadow.lg
```

#### Glass Material (v2.1 - Modern Touch)
```
Glass Background: .ultraThinMaterial (SwiftUI native)
- Usage: Navigation bars, toolbars, non-scrolling overlays
- Warning: Do NOT use on scrollable content (performance)
- Code: GlassMaterial.ultraThin
```

---

## Core Components

Components are modular building blocks. Each component is mapped to existing SwiftUI code in `ios/ZhitiaoPrototype/Components/`.

### Button Component

Buttons trigger user actions and must communicate clear intent with immediate feedback.

#### Design Principles
- Use verb-first labels ("开始学习" not "学习")
- One Primary button per screen (visual hierarchy)
- All buttons support Dynamic Type
- Minimum touch target: 44×44pt (even if visual is smaller)

#### Variants

##### Primary Button
**Purpose**: Main call-to-action (maximum one per screen)

**Visual Style**:
- Fill: Brand Primary (#AB1D22)
- Text: White, Headline (17pt Semibold)
- Corner Radius: 12pt
- Height: 50pt
- Shadow: Medium (v2.1 enhancement)
- Padding: 20pt horizontal
- Text Alignment: Center

**States**:
- Default: 100% opacity, Shadow Medium
- Pressed: 95% scale, haptic medium impact, 0.1s duration
- Disabled: 40% opacity, no shadow

**Usage Examples**:
- "开始学习" (Start learning from quote detail)
- "生成文段" (Generate paragraph after selection)
- "提交练习" (Submit practice results)

**Code Reference**: `DesignButton.swift` → `.primary` style

---

##### Secondary Button
**Purpose**: Alternative or parallel actions alongside Primary

**Visual Style**:
- Fill: Transparent
- Stroke: 1.5pt Brand Primary
- Text: Brand Primary, Headline
- Corner Radius: 12pt
- Height: 50pt
- No shadow (lighter weight)

**States**:
- Default: Stroke solid
- Pressed: 95% scale + fill Brand Primary 5% opacity
- Disabled: 40% opacity

**Usage Examples**:
- "重新选择" (Re-select options)
- "查看详情" (View details, when Primary is "Start")

**Code Reference**: `DesignButton.swift` → `.secondary` style

---

##### Tertiary Button
**Purpose**: Low-priority actions, de-emphasized

**Visual Style**:
- Text-only: Brand Primary, Headline
- No background, no border
- Underline appears on press (v2.1 micro-interaction)
- Height: auto (natural text height)

**States**:
- Default: Text only
- Pressed: Slight underline, 97% scale
- Disabled: Text Tertiary color

**Usage Examples**:
- "跳过" (Skip onboarding step)
- "稍后提醒" (Remind me later)

**Code Reference**: `DesignButton.swift` → `.tertiary` style

---

##### Ghost Button (v2.1 - Floating Actions)
**Purpose**: Actions floating on images or colored backgrounds

**Visual Style**:
- Fill: rgba(255, 255, 255, 0.2) with 10pt blur (glass effect)
- Text: White, Headline
- Corner Radius: 12pt
- Height: 44pt
- Padding: 16pt horizontal

**States**:
- Default: Translucent glass
- Pressed: opacity 80%, scale 0.95

**Usage Examples**:
- Secondary actions on QuoteCard overlays
- Floating toolbar buttons

---

##### Icon Button
**Purpose**: Icon-only actions in toolbars and navigation

**Visual Style**:
- Size: 44×44pt (touch target)
- Icon: SF Symbol 20pt
- Color: Text Secondary (default)
- Background: Transparent
- Hover/Press: Background Tertiary circular background (40pt circle)

**Usage Examples**:
- Navigation bar icons (back, search, settings)
- Toolbar actions (favorite, share)

**Code Reference**: System Button with custom styling

---

### TextField Component

Text input fields must clearly communicate state and provide helpful validation feedback.

#### Standard TextField
**Purpose**: General text input

**Visual Style**:
- Background: Background Secondary (#FAFAFA)
- Border: 1pt Background Tertiary (default state)
- Border Focus: 2pt Brand Primary (active state)
- Corner Radius: 12pt
- Height: 50pt
- Padding: 16pt horizontal
- Text: Body (17pt Regular), Text Primary
- Placeholder: Body, Text Tertiary
- Cursor: Brand Primary

**States**:
- Default: Subtle border
- Focus: Bold Brand Primary border, no shadow
- Error: Border Error color + shake animation (v2.1)
- Success: Border Success color + checkmark icon right (v2.1)
- Disabled: Background Tertiary, Text Tertiary

**Code Reference**: `DesignTextField.swift` → standard style

---

#### Email TextField (Specialized)
**Purpose**: Email input with validation

**Additional Features**:
- Left Icon: SF Symbol `envelope.fill`, Text Secondary
- Format Validation: Real-time email regex check
- Error Message: Below field, Caption 1, Error color
- Success Indicator: Checkmark icon (right side)

**Validation States**:
- Invalid: Red border + "请输入有效的邮箱地址"
- Valid: Green checkmark appears

**Code Reference**: `DesignTextField.swift` → `.email` variant

---

#### Code Input (6-Digit Verification)
**Purpose**: Verification code entry

**Visual Style**:
- Layout: 6 separate cells, horizontal
- Cell Size: 48pt width × 56pt height
- Spacing: 8pt between cells
- Border: 2pt Background Tertiary (empty state)
- Border Filled: 2pt Brand Primary (filled state)
- Text: Title 1 (28pt Regular), center-aligned
- Corner Radius: 12pt per cell

**Interaction**:
- Auto-focus next cell on input
- Paste support: auto-distribute 6 digits
- Backspace: clear current, focus previous
- Haptic feedback on each input

**Code Reference**: `Components/CodeInput.swift` (removed in v2.0, but architecture remains)

---

### Card Component

Cards are content containers, with special attention to QuoteCard using Instagram Post aesthetics.

#### QuoteCard (Instagram Post Style)
**Purpose**: Display quotes in a visually engaging, social-media-inspired format

**Visual Style**:
- Background: White
- Corner Radius: 20pt (v2.1 increased for youthful feel)
- Shadow: Medium
- Padding: 16pt
- Max Width: Screen width - 32pt (16pt margins each side)

**Structure**:

1. **Header Section** (40pt height)
   - Author Avatar: 32pt diameter circle
     - Placeholder: Linear gradient Brand Primary to Brand Accent
     - Position: Left aligned
   - Author Name: Headline (17pt Semibold), Text Primary
     - Position: 8pt right of avatar, vertically centered
   - Source/Dynasty: Subhead (15pt Regular), Text Tertiary
     - Position: Below author name, 2pt spacing

2. **Quote Body** (flexible height)
   - Text: Quote Body style (18pt Medium)
   - Color: Text Primary
   - Line Height: 1.6
   - Alignment: Left (Chinese text flows naturally left-aligned)
   - Padding: 12pt top, 16pt bottom

3. **Footer** (optional, 36pt height if present)
   - Metadata Tags: Horizontal layout
     - Difficulty: Chip with Background Secondary, 6pt padding
     - Theme: Chip with Background Secondary
     - Chip Text: Caption 1, Text Secondary
     - Spacing: 8pt between chips
   - Action Button: Tertiary Button "开始学习" (far right)

**Responsive Adjustments**:
- iPhone SE: Reduce padding to 12pt, author name 16pt
- iPhone Max: Increase quote text to 19pt

**Code Reference**: `Views/Quote/QuoteCard.swift`

---

#### ContentCard (General Purpose)
**Purpose**: Generic container for generated text, practice results, settings sections

**Visual Style**:
- Background: White
- Corner Radius: 16pt
- Shadow: Small
- Padding: 16pt

**Usage Examples**:
- AI-generated paragraph display
- Practice session summary
- Settings option groups

**Variants**:
- Flat: No shadow (for nested cards)
- Elevated: Medium shadow (for primary content)

**Code Reference**: Reusable modifier in SwiftUI

---

### Modal & Toast

#### Modal
**Purpose**: Full attention required, blocking interactions

**Visual Style**:
- Background: White
- Corner Radius: 28pt (top corners only, bottom aligned to screen)
- Shadow: Large
- Max Width: Screen width - 32pt margin (centered on iPad)
- Backdrop: rgba(0, 0, 0, 0.4) with 8pt blur

**Structure**:
- Handle: 36pt × 5pt rounded pill, Background Tertiary, centered, 8pt from top
- Content Area: Padding 20pt (top 12pt if handle present)
- Action Area: Bottom-aligned, 16pt from bottom + safe area

**Animation** (v2.1):
- Entry: Slide up from bottom + fade in
  - Duration: 0.4s
  - Spring: damping 0.8, response 0.35
- Exit: Slide down + fade out
  - Duration: 0.3s
  - Easing: easeInOut

**Interaction**:
- Drag to dismiss: Swipe down on handle or content
- Tap backdrop: Dismiss (optional, based on context)

**Code Reference**: `DesignModal.swift`

---

#### Toast
**Purpose**: Lightweight notifications, non-blocking

**Visual Style**:
- Background: rgba(0, 0, 0, 0.85) with 10pt blur
- Text: White, Callout (16pt Regular)
- Corner Radius: 12pt
- Padding: 12pt horizontal, 10pt vertical
- Max Width: Screen width - 64pt
- Position: Top safe area + 8pt

**Animation** (v2.1):
- Entry: Slide from top + fade in, spring animation
- Duration: Auto-dismiss after 2 seconds
- Exit: Fade out, 0.3s

**Types**:
- Default: Black background
- Success: Success color background (v2.1)
- Error: Error color background (v2.1)

**Code Reference**: `DesignToast.swift`

---

## Page Templates

Page templates define complete screen layouts with responsive rules across three iPhone size breakpoints. Each template includes layout structure, visual specifications, interaction patterns, and responsive adjustments.

**V1.0 Core Pages** (18 pages total):
1. Splash & Onboarding (2 pages)
2. Authentication Flow (3 pages)
3. Quote Module (3 pages)
4. Selection Flow (2 pages)
5. Generation Module (2 pages)
6. Practice Module (3 pages)
7. Gamification (1 page)
8. Settings & Profile (2 pages)

---

## 1. Splash & Onboarding

### 1.1 SplashView (启动页)
**Purpose**: App launch screen, brand introduction

**Visual Style**:
- Background: Linear gradient
  - Top: Brand Primary (#AB1D22)
  - Bottom: Brand Primary darkened 20%
- Logo: App icon centered, 120pt size
- App Name: "纸条AI练笔" below logo
  - Font: SF Pro Display 28pt Bold
  - Color: White
- Tagline: "让每一句名句，都成为你的灵感" (optional)
  - Font: Body, White with 80% opacity
  - Position: 24pt below app name

**Animation**:
- Logo: Fade in + scale from 0.8 to 1.0, duration 0.6s
- Delay 1.5s, then transition to next screen

**Loading Indicator**:
- Position: Bottom safe area + 40pt
- Style: iOS native, white color

**Version Info** (bottom):
- Text: "v1.0.0" (Caption 2, White 60% opacity)
- Position: Bottom safe area + 16pt

**Code Reference**: App entry point, temporary view

---

### 1.2 OnboardingView (首次引导)
**Purpose**: Privacy agreement and first-time user onboarding

**Layout Structure**:
- **Full-screen modal** (cannot dismiss)
- Background: White
- Safe area respected

**Content Area**:

1. **Hero Illustration** (top 40% of screen)
   - Illustration: Minimalist line art showing student + book + sparkles
   - Size: 240pt × 240pt
   - Position: Center horizontally, 80pt from top
   - Style: Line art with Brand Primary accent

2. **Welcome Section**
   - Title: "欢迎使用纸条AI练笔" (Title 1, Text Primary)
   - Description: Multi-line explanation (Body, Text Secondary)
     - "通过AI智能辅导，提升你的写作能力"
     - Line height: 1.6
   - Position: 32pt below illustration

3. **Privacy Agreement Section**
   - Checkbox + Text layout
   - Checkbox: 24pt, Brand Primary when checked
   - Text: "我已阅读并同意" (Callout, Text Secondary)
   - Links: "《隐私政策》" and "《用户协议》" (Brand Primary, underlined)
   - Position: 40pt below description
   - Tap link: Open web view or modal with full text

4. **CTA Button**
   - "开始使用" Primary Button
   - Position: Bottom safe area + 16pt
   - State: Disabled until checkbox checked

**Responsive Rules**:
- iPhone SE: Reduce illustration to 200pt, reduce spacing to 24pt
- iPhone Max: Increase illustration to 280pt

**Code Reference**: First launch flow, saved state in UserDefaults

---

## 2. Authentication Flow

### 2.1 AuthEmailView (邮箱输入页)
**Purpose**: Email entry for login/signup

**Navigation Bar**:
- Style: Inline, translucent
- Left Item: Back button (if not first-time user)
- Title: None (clean minimal design)

**Content Area**:

1. **Header Section** (80pt from top)
   - Icon: SF Symbol `envelope.circle.fill`, 64pt, Brand Primary
   - Title: "登录/注册" (Title 1, Text Primary)
   - Subtitle: "使用邮箱验证码快速登录" (Body, Text Secondary)
   - Spacing: 12pt between icon and title, 8pt between title and subtitle

2. **Email Input** (40pt below header)
   - Email TextField (specialized variant)
   - Placeholder: "请输入邮箱地址"
   - Left Icon: `envelope.fill`, Text Secondary
   - Real-time validation indicator (checkmark when valid)

3. **Privacy Reminder** (optional, 16pt below input)
   - Text: "我们重视您的隐私，详见《隐私政策》" (Footnote, Text Tertiary)
   - Link: Tappable, opens privacy policy

4. **Send Code Button**
   - "发送验证码" Primary Button
   - Position: 32pt below input (or privacy reminder)
   - State: Disabled until valid email entered
   - Loading State: Show spinner, text "发送中..."
   - Cooldown State: "重新发送 (59s)" with countdown

**Error Handling**:
- Invalid Email: Red border + shake animation + error message below
- Network Error: Toast notification
- Rate Limited: Toast "请求过于频繁，请稍后再试"

**Responsive Rules**:
- iPhone SE: Reduce top padding to 60pt
- Landscape: Center content vertically

**Code Reference**: `Features/Auth/AuthEmailView.swift` (planned)

---

### 2.2 AuthVerifyCodeView (验证码输入页)
**Purpose**: 6-digit verification code entry

**Navigation Bar**:
- Style: Inline
- Left Item: Back button (returns to email input)
- Right Item: None

**Content Area**:

1. **Header Section** (60pt from top)
   - Icon: SF Symbol `envelope.badge.fill`, 64pt, Brand Primary
   - Title: "输入验证码" (Title 1, Text Primary)
   - Subtitle: "验证码已发送至 user@example.com" (Body, Text Secondary)
     - Email should be truncated if too long: "us...@example.com"
   - Spacing: Same as AuthEmailView

2. **Code Input Section** (48pt below header)
   - 6-Digit Code Input (specialized component)
   - Cell Size: 48pt × 56pt each
   - Spacing: 8pt between cells
   - Auto-focus first cell on appear
   - Auto-submit when 6 digits entered

3. **Resend Section** (24pt below code input)
   - Text: "没有收到验证码？" (Callout, Text Secondary)
   - Button: "重新发送" Tertiary Button (inline)
   - Cooldown: "重新发送 (59s)" during cooldown period
   - Spacing: Horizontal layout with 4pt gap

4. **Loading/Verifying State**
   - Overlay spinner when verifying code
   - Text: "验证中..." (Headline, Text Secondary)
   - Semi-transparent backdrop

**Error Handling**:
- Invalid Code: All cells shake + red border, clear after 0.5s
- Error Toast: "验证码错误，请重新输入"
- Expired Code: Toast + auto-clear cells

**Success Transition**:
- Checkmark animation in all cells
- Haptic success feedback
- Navigate to grade selection after 0.5s

**Responsive Rules**:
- iPhone SE: Reduce cell size to 44pt × 52pt
- iPhone Max: Increase cell size to 52pt × 60pt

**Code Reference**: `Features/Auth/AuthVerifyCodeView.swift` (planned)

---

### 2.3 AuthGradeView (年级选择页)
**Purpose**: One-time grade selection for content personalization

**Navigation Bar**: None (full-screen modal style)

**Content Area**:

1. **Header Section** (100pt from top, centered)
   - Icon: SF Symbol `graduationcap.fill`, 80pt, Brand Primary
   - Title: "选择你的年级" (Large Title, Text Primary)
   - Subtitle: "我们会根据你的年级推荐合适的内容" (Body, Text Secondary)
   - Spacing: 16pt between elements

2. **Grade Selection Cards** (64pt below header)
   - Layout: Vertical stack, 3 cards
   - Spacing: 16pt between cards

**Grade Card Style**:
- Size: Full width - 32pt margins, 80pt height
- Corner Radius: 16pt
- Default State:
  - Background: Background Secondary
  - Border: 1pt Background Tertiary
- Selected State:
  - Background: Brand Primary with 10% opacity
  - Border: 2pt Brand Primary
  - Checkmark icon: Right side, 24pt

**Card Content**:
1. **小学 (Primary School)**
   - Icon: SF Symbol `book.fill`, 32pt, Brand Primary (when selected)
   - Title: "小学" (Title 3, Text Primary)
   - Description: "适合 6-12 岁" (Callout, Text Secondary)

2. **初中 (Junior High)**
   - Icon: SF Symbol `pencil.and.outline`, 32pt
   - Title: "初中" (Title 3)
   - Description: "适合 12-15 岁"

3. **高中 (Senior High)**
   - Icon: SF Symbol `lightbulb.fill`, 32pt
   - Title: "高中" (Title 3)
   - Description: "适合 15-18 岁"

**Action Button**:
- "开始体验" Primary Button
- Position: Bottom safe area + 16pt
- State: Disabled until selection made
- Animation: Fade in + slide up when selection made

**Skip Option** (optional, for returning users):
- "跳过" Tertiary Button
- Position: Above primary button, 12pt spacing

**Responsive Rules**:
- iPhone SE: Reduce card height to 72pt, icon to 28pt
- iPhone Max: Increase card height to 88pt, icon to 36pt

**Code Reference**: `Features/Auth/AuthGradeView.swift` (planned)

---

## 3. Quote Module

### 3.1 QuoteListView
**Purpose**: Main browsing page for discovering quotes

**Navigation Bar**:
- Title: "名句库" Large Title style, bold
- Style: .large navigation bar with translucent background
- Right Item: Search icon button (magnifying glass SF Symbol)
- Behavior: Collapses to inline on scroll

**Filter Bar** (Sticky below nav):
- Layout: Horizontal scroll, no scroll indicator
- Chips: Background Secondary, 8pt corner radius
  - Padding: 10pt vertical, 16pt horizontal
  - Text: Subhead, Text Secondary
- Active Chip: Brand Primary fill, White text
- Spacing: 8pt between chips
- Content Inset: 16pt leading/trailing

**Content Area**:
- Layout: Vertical scroll, LazyVStack
- Card Spacing: 12pt between QuoteCards
- Pull-to-refresh: Standard iOS indicator
- Infinite Scroll: Load more at 80% scroll position

**Empty State** (v2.1 - Illustration):
- Illustration: Minimalist line art (book/lightbulb, ~160pt size)
- Headline: "还没有收藏的名句" (Title 3, Text Secondary)
- Description: Optional subtext (Body, Text Tertiary)
- CTA: "去探索" Primary Button
- Vertical spacing: 24pt between elements
- Center aligned

**Loading State**:
- Skeleton Cards: 5 shimmer placeholders (v2.1 enhancement)
- Shimmer: Gradient animation, 1.5s duration

**Responsive Rules**:

| Element | iPhone SE (320pt) | iPhone Standard (375pt) | iPhone Max (430pt) |
|---------|-------------------|-------------------------|---------------------|
| Content Padding | 12pt | 16pt | 20pt |
| Card Spacing | 10pt | 12pt | 16pt |
| Filter Chip Height | 36pt | 40pt | 40pt |
| Empty Illustration | 140pt | 160pt | 180pt |

**Landscape** (Max only):
- Optional: 2-column grid for QuoteCards
- Minimum card width: 300pt

**Code Reference**: `Views/Quote/QuoteListView.swift`

---

### 3.2 QuoteDetailView (名句详情页)
**Purpose**: Detailed view of a single quote with background story and context

**Navigation Bar**:
- Style: Large, translucent
- Left Item: Back button
- Right Item: Favorite icon button (star, toggleable)
- Title: None (content serves as title)

**Content Area** (Vertical scroll):

1. **Quote Section** (top, full QuoteCard style)
   - Same as QuoteCard component
   - Fixed at top, not scrollable
   - Height: Auto based on content

2. **Background Story Section** (24pt below quote)
   - Header: "背景故事" (Title 3, Text Primary)
   - Icon: SF Symbol `book.closed.fill`, inline with header, 20pt
   - Content: Paragraph text (Body, Text Secondary)
   - Line Height: 1.8
   - Padding: 20pt horizontal
   - Background: Background Secondary (subtle container)
   - Corner Radius: 12pt
   - Margin: 16pt horizontal

3. **Usage Scenarios Section** (20pt below)
   - Header: "适用场景" (Title 3, Text Primary)
   - Icon: SF Symbol `lightbulb.fill`, inline
   - Content: Bulleted list or chips
   - Chip Style:
     - Background: Background Primary
     - Border: 1pt Background Tertiary
     - Padding: 8pt horizontal, 6pt vertical
     - Corner Radius: 8pt
     - Text: Callout, Text Secondary
   - Layout: Horizontal wrap, 8pt spacing

4. **Difficulty Indicator** (16pt below)
   - Label: "难度等级" (Headline, Text Secondary)
   - Visual: 3 stars (filled/unfilled)
     - Filled: Brand Accent (#F7B801)
     - Unfilled: Background Tertiary
   - Size: 20pt per star, 4pt spacing

5. **Related Quotes** (24pt below, optional V2.0)
   - Header: "相关名句" (Title 3)
   - Layout: Horizontal scroll, 3-4 mini QuoteCards
   - Card Size: 280pt width, 160pt height
   - Spacing: 12pt between cards

**Bottom Action Area** (fixed):
- Background: Blur material (ultraThinMaterial)
- Height: 80pt + safe area
- Padding: 16pt
- Button: "开始学习" Primary Button, full width

**Empty State** (if no background story available):
- Icon: SF Symbol `doc.text.fill`, 48pt, Text Tertiary
- Text: "暂无背景介绍" (Body, Text Secondary)

**Responsive Rules**:
- iPhone SE: Reduce padding to 12pt, smaller star size (16pt)
- iPhone Max: Increase content width max 600pt, centered

**Animations**:
- Scroll: Parallax effect on quote card (slower scroll rate, v2.1)
- Favorite: Heart scale + fill animation when tapped

**Code Reference**: `Views/Quote/QuoteDetailView.swift` (planned)

---

### 3.3 QuoteSearchView (名句搜索页)
**Purpose**: Search quotes by keyword, author, or theme

**Navigation Bar**:
- Style: Inline
- Left Item: Cancel button (text-only, Brand Primary)
- Search Bar: Full-width, auto-focused on appear

**Search Bar Style**:
- Background: Background Secondary
- Corner Radius: 10pt
- Height: 44pt
- Placeholder: "搜索名句、作者或主题" (Body, Text Tertiary)
- Icon: SF Symbol `magnifyingglass`, left side, 18pt
- Clear Button: `xmark.circle.fill`, right side (appears when text present)

**Content States**:

1. **Initial State** (no search yet)
   - Recent Searches (if available):
     - Header: "最近搜索" (Headline, Text Secondary)
     - List: Up to 5 recent searches
     - Item: Text (Body), with delete button (swipe left)
     - Tap: Re-initiate that search
   - Trending Searches:
     - Header: "热门搜索" (Headline, Text Secondary)
     - Layout: Horizontal wrap chips
     - Chip Style: Same as QuoteDetailView scenarios
     - Tap: Search that term

2. **Searching State** (while typing)
   - Auto-suggestions below search bar
   - Layout: List of suggestions, max 5 visible
   - Item Style:
     - Icon: SF Symbol `magnifyingglass`, 16pt, Text Tertiary
     - Text: Matched text (Body, Text Primary)
     - Matched keyword: Bold highlight
   - Background: White
   - Shadow: Small

3. **Results State**
   - Same layout as QuoteListView
   - Result count: "找到 23 个结果" (Subhead, Text Secondary)
   - Position: 12pt below search bar
   - QuoteCards: Vertical scroll

4. **Empty Results State**
   - Illustration: Magnifying glass with "X" mark (v2.1)
   - Text: "没有找到相关名句" (Title 3, Text Secondary)
   - Suggestion: "试试其他关键词" (Body, Text Tertiary)
   - Recommended Quotes: 3 random popular quotes

**Keyboard Handling**:
- Dismiss keyboard: Scroll down gesture
- Search button: Trigger search immediately
- Respect keyboard safe area (adjust bottom content inset)

**Responsive Rules**:
- iPhone SE: Show 3 suggestions max, reduce card size
- iPhone Max: Show 6 suggestions max

**Performance**:
- Debounce search input: 0.3s delay before API call
- Cancel previous search if new input detected

**Code Reference**: `Views/Quote/QuoteSearchView.swift` (planned)

---

## 4. Selection Flow

### 4.1 SelectionView
**Purpose**: Progressive selection flow (minimum 3 rounds)

**Progress Indicator** (Top, 24pt from safe area):
- Layout: Horizontal, 3 circles + 2 connecting lines
- Circle Size: 12pt diameter
- Line: 2pt height, 40pt width
- Colors:
  - Completed: Success color (filled circle)
  - Active: Brand Primary (filled circle + outer ring 20pt)
  - Upcoming: Background Tertiary (outline only)
- Animation: Scale circle on completion (v2.1)

**Dimension Card** (Center region):
- Background: White
- Corner Radius: 20pt
- Shadow: Medium
- Padding: 20pt
- Structure:
  - Title: "选择情感基调" (Title 2, Text Primary)
  - Description: "这句话让你感受到..." (Body, Text Secondary)
  - Spacing: 12pt between title and description

**Options List**:
- Layout: Vertical stack, 2-4 option cards
- Spacing: 12pt between options

**Option Card**:
- Height: 60pt
- Corner Radius: 12pt
- Padding: 16pt horizontal
- Default State:
  - Background: Background Secondary
  - Border: 1pt Background Tertiary
  - Text: Headline, Text Primary
- Selected State:
  - Background: Brand Primary with 10% opacity
  - Border: 2pt Brand Primary
  - Text: Headline, Brand Primary
  - Checkmark: SF Symbol `checkmark.circle.fill`, right side, 20pt

**Interaction** (v2.1 Micro-interaction):
- Tap Animation: Gentle bounce
  - Scale: 1.0 → 0.97 → 1.02 → 1.0
  - Duration: 0.4s, spring damping 0.7
- Haptic: Light impact on selection

**Navigation**:
- "下一步" Primary Button
  - Position: Bottom, safe area + 16pt
  - State: Disabled (40% opacity) until selection made
  - Appearance: Fade in + slide up when selection made (v2.1)

**Responsive Rules**:

| Element | iPhone SE | iPhone Standard | iPhone Max |
|---------|-----------|-----------------|------------|
| Dimension Card Padding | 16pt | 20pt | 24pt |
| Option Height | 56pt | 60pt | 64pt |
| Progress Circle | 10pt | 12pt | 14pt |

**Code Reference**: `Views/Selection/SelectionView.swift`

---

### 4.2 SelectionProgressView (选择进度回顾)
**Purpose**: Review all selections made before generation (optional confirmation step)

**Navigation Bar**:
- Style: Inline
- Left Item: Back button (returns to last selection round)
- Right Item: Close button (cancel entire selection flow)
- Title: "确认选择" (Headline)

**Content Area** (Vertical scroll):

1. **Quote Summary** (top, 16pt from safe area)
   - Mini QuoteCard (compact version)
   - Height: 120pt
   - Same styling as full QuoteCard, reduced padding

2. **Selection Path Section** (24pt below quote)
   - Header: "你的选择路径" (Title 3, Text Primary)
   - Icon: SF Symbol `arrow.triangle.branch`, inline

**Selection Item Style**:
- Layout: Vertical list, 3+ items
- Spacing: 12pt between items
- Each Item:
  - Container: Background Secondary, 12pt corner radius
  - Padding: 16pt
  - Structure:
    - Round Number: Circle with gradient (Brand Primary → Brand Accent)
      - Size: 32pt diameter
      - Text: "1", "2", "3" (Headline, White)
    - Dimension Label: "情感基调" (Title 3, Text Primary)
    - Selected Value: "温暖积极" (Body, Text Secondary)
    - Spacing: 12pt between round and labels
  - Edit Button: SF Symbol `pencil.circle`, right side, 24pt (v2.0)

3. **AI Insight Section** (24pt below, v2.1 enhancement)
   - Container: ContentCard with subtle gradient background
   - Icon: SF Symbol `sparkles`, 20pt, Brand Accent
   - Title: "AI 分析" (Headline, Text Primary)
   - Content: "根据你的选择，我们将生成一篇温暖励志的文段..." (Body, Text Secondary)
   - Line Height: 1.6

**Bottom Action Area** (fixed):
- Background: Blur material
- Height: 80pt + safe area
- Padding: 16pt
- Button: "开始生成" Primary Button, full width
- Subtext: "预计需要 3-5 秒" (Caption 1, Text Tertiary, center)

**Animations**:
- Items: Staggered fade-in on appear (0.1s delay each, v2.1)
- Round number: Pulse animation when first shown

**Responsive Rules**:
- iPhone SE: Reduce item padding to 12pt, smaller round (28pt)
- iPhone Max: Max content width 600pt, centered

**Code Reference**: `Views/Selection/SelectionProgressView.swift` (planned)

---

## 5. Generation Module

### 5.1 GenerationView (生成中页面)
**Purpose**: Loading state while AI generates content

**Layout Structure**:
- Full-screen, centered content
- Background: White
- Non-dismissible during generation

**Content Area** (vertically centered):

1. **Animation Section**
   - Lottie Animation: AI writing/thinking animation
   - Size: 200pt × 200pt
   - Style: Abstract, minimal, Brand Primary color scheme
   - Fallback: iOS native progress ring if Lottie unavailable

2. **Status Text** (24pt below animation)
   - Primary: "AI 正在为你创作..." (Title 2, Text Primary)
   - Secondary: Random motivational messages, rotating every 2s (Body, Text Secondary)
     - "思考中..."
     - "组织语言..."
     - "润色文字..."
   - Center aligned

3. **Progress Indicator** (16pt below text, optional)
   - Linear progress bar: 0-100%
   - Height: 4pt
   - Width: 200pt
   - Filled: Brand Primary
   - Background: Background Tertiary
   - Rounded caps
   - Animation: Smooth fill, not jerky

4. **Tip Section** (40pt below progress, v2.1)
   - Icon: SF Symbol `lightbulb`, 16pt, Brand Accent
   - Text: "小提示：生成后可以重新生成最多3次" (Callout, Text Tertiary)
   - Layout: Horizontal, icon left
   - Background: Background Secondary
   - Padding: 12pt
   - Corner Radius: 8pt
   - Width: Screen width - 64pt

**Cancel Option** (bottom):
- Button: "取消" Tertiary Button
- Position: Bottom safe area + 16pt
- Confirmation Alert: "确定要取消生成吗？" with "取消" and "确定" options

**Error Handling**:
- Timeout: After 15s, show error message
- Network Error: Specific error message + "重试" button

**Animations**:
- Motivational text: Fade crossfade transition
- Progress bar: Smooth width animation

**Responsive Rules**:
- iPhone SE: Reduce animation size to 160pt
- iPhone Max: Increase animation size to 240pt

**Code Reference**: `Views/Generation/GenerationView.swift` (planned)

---

### 5.2 GenerationResultView
**Purpose**: Display AI-generated content with scores and feedback

**Score Section** (Top):

1. **Overall Score Ring**
   - Size: 120pt diameter (100pt on SE, 140pt on Max)
   - Style: Circular progress ring, 8pt stroke width
   - Gradient Fill: Brand Primary → Brand Accent (v2.1 enhancement)
   - Background Ring: Background Tertiary, 8pt stroke
   - Center Content:
     - Score: Score Label style (24pt Bold SF Rounded)
     - Max Score: "/100" (Caption 1, Text Tertiary)
   - Animation: Stroke animates from 0 to score value, 1.5s ease-out

2. **Dimension Scores** (Below ring, 16pt spacing)
   - Layout: 4-column grid (2×2 on SE)
   - Spacing: 12pt horizontal, 8pt vertical
   - Each Dimension:
     - Icon: SF Symbol 16pt, Brand Primary
     - Label: "思想深刻" (Caption 1, Text Secondary)
     - Score: "21/25" (Footnote, Text Primary)
   - Alignment: Center-aligned within column

**Content Section** (24pt below scores):

1. **ContentCard Container**
   - Corner Radius: 16pt
   - Shadow: Small
   - Padding: 20pt
   - Background: Subtle gradient - White (top) → Background Secondary 5% (bottom) (v2.1)

2. **Generated Text**
   - Text: Generated Text style (17pt Regular)
   - Color: Text Primary
   - Line Height: 1.8
   - Alignment: Justified (for Chinese)
   - First Line: Indent 2 characters (traditional Chinese format)

3. **Metadata Footer**
   - Word Count: "共 156 字" (Footnote, Text Tertiary)
   - Alignment: Right
   - Spacing: 12pt above

**Suggestions Section** (Collapsible, 20pt below content):
- Header:
  - Title: "💡 改进建议" (Headline, Text Primary)
  - Expand/Collapse Icon: SF Symbol `chevron.down`/`up`, right side
- Expanded State:
  - List: Bullet points, Body style, Text Secondary
  - Spacing: 8pt between items
  - Animation: Smooth height expansion, 0.3s ease-out

**Actions** (Bottom, safe area + 16pt):
- Layout: Vertical stack if both buttons present
- Spacing: 12pt between buttons

1. **Regenerate Button** (Secondary)
   - Label: "重新生成 (剩余 2 次)"
   - Only shown if quota > 0
   - Dynamic label updates with remaining count

2. **Practice Button** (Primary)
   - Label: "开始练习"
   - Always present

**Empty/Error States**:
- Failed Generation:
  - Icon: SF Symbol `exclamationmark.triangle`, 48pt, Error color
  - Message: Error-specific text (Body, Text Secondary)
  - Retry Button: Secondary Button "重试"

**Responsive Rules**:

| Element | iPhone SE (320pt) | iPhone Standard (375pt) | iPhone Max (430pt) |
|---------|-------------------|-------------------------|---------------------|
| Score Ring | 100pt | 120pt | 140pt |
| Dimension Grid | 2×2 | 4×1 | 4×1 |
| Content Padding | 16pt | 20pt | 24pt |
| Text Size | 16pt | 17pt | 17pt |

**Code Reference**: `Views/Generation/GenerationResultView.swift`

---

## 6. Practice Module

### 6.1 PracticeIntroView (练习准备页)
**Purpose**: Introduction to practice session, explain rules

**Navigation Bar**:
- Style: Inline
- Left Item: Back button
- Title: "开始练习" (Headline)

**Content Area** (Vertical scroll):

1. **Hero Section** (40pt from top)
   - Icon: SF Symbol `brain.head.profile`, 80pt, Brand Primary
   - Title: "回忆练习" (Title 1, Text Primary)
   - Subtitle: "测试你对这段文字的记忆" (Body, Text Secondary)
   - Center aligned

2. **Practice Info Card** (32pt below)
   - Container: ContentCard, elevated
   - Padding: 20pt
   - Content:
     - Original Text Preview: First 2 lines of generated paragraph
     - Ellipsis: "..." to indicate more content
     - Word Count: "共 156 字" (Callout, Text Tertiary)
   - Corner Radius: 16pt

3. **Rules Section** (24pt below)
   - Header: "练习规则" (Title 3, Text Primary)
   - Icon: SF Symbol `list.bullet.clipboard`, inline
   - Rules List: 4 items, numbered
     - Layout: Vertical stack, 12pt spacing
     - Each Item:
       - Number: Circle, 24pt, Brand Primary background
       - Text: Body style, Text Secondary
       - Content examples:
         1. "文段将被拆分为 5-10 个单元"
         2. "每个单元有 4 个质量选项"
         3. "选择最接近原文的选项"
         4. "根据准确率和速度评分"

4. **Scoring Preview** (20pt below, v2.1)
   - Header: "评分标准" (Title 3, Text Primary)
   - Grid: 2×2 layout
   - Each Metric:
     - Icon: 20pt SF Symbol
     - Label: Callout, Text Secondary
     - Weight: "25%" (Caption 1, Text Tertiary)
   - Metrics:
     - 准确率 (checkmark.circle)
     - 质量分 (star.fill)
     - 速度分 (timer)
     - 综合分 (chart.bar.fill)

**Bottom Action Area** (fixed):
- Background: White with shadow top
- Padding: 16pt + safe area
- Button: "开始练习" Primary Button, full width
- Subtext: "预计需要 3-5 分钟" (Caption 1, Text Tertiary, center)

**Responsive Rules**:
- iPhone SE: Reduce hero icon to 64pt, 2-column rules
- iPhone Max: Increase hero icon to 96pt

**Code Reference**: `Views/Practice/PracticeIntroView.swift` (planned)

---

### 6.2 PracticeSessionView (练习进行页)
**Purpose**: Active practice session, unit-by-unit recall

**Navigation Bar**:
- Style: Inline, translucent
- Left Item: Pause button (SF Symbol `pause.circle`)
- Right Item: Close button (shows confirmation alert)
- Title: None

**Top Progress Bar**:
- Position: Below nav bar, edge-to-edge
- Height: 6pt
- Filled: Brand Primary
- Background: Background Tertiary
- Progress: "3/8" (current unit / total units)
- Animation: Smooth fill as progress advances

**Content Area** (vertically centered):

1. **Unit Header** (24pt from top progress)
   - Unit Number: "第 3 单元" (Title 3, Text Primary)
   - Original Segment: "温暖的阳光洒在..." (Quote Body style, Text Primary)
   - Background: Background Secondary
   - Padding: 16pt
   - Corner Radius: 12pt
   - Margin: 16pt horizontal

2. **Options Section** (24pt below header)
   - Instruction: "选择最接近原文的选项" (Callout, Text Secondary, center)
   - Spacing: 12pt below instruction
   - Options: 4 cards, vertical stack, 12pt spacing

**Option Card Style**:
- Height: 80pt (auto if text wraps)
- Corner Radius: 12pt
- Padding: 16pt
- Default State:
  - Background: Background Primary
  - Border: 1pt Background Tertiary
- Selected State:
  - Background: Brand Primary 10% opacity
  - Border: 2pt Brand Primary
- Quality Indicator (left):
  - Circle: 32pt diameter
  - Label: "1.0", "0.75", "0.5", "0.25" (Headline)
  - Color: Gradient from Success (1.0) to Error (0.25)
- Option Text: Body style, Text Primary, multi-line
- Layout: Horizontal (quality indicator + text)

3. **Timer Section** (bottom, floating)
   - Background: Blur material, 48pt height
   - Layout: Horizontal, centered
   - Icon: SF Symbol `timer`, 20pt, Text Secondary
   - Time: "00:32" (Headline, Text Primary)
   - Position: Above safe area + 16pt

**Interaction**:
- Tap option: Select + auto-advance to next unit after 0.5s
- Haptic: Light impact on selection
- Animation: Selected option scales slightly (1.02) then bounces back

**Pause Modal**:
- Style: Bottom sheet modal
- Content:
  - Title: "练习已暂停" (Title 2)
  - Progress: "已完成 3/8 单元" (Body, Text Secondary)
  - Actions:
    - "继续练习" Primary Button
    - "退出练习" Secondary Button (shows confirmation)

**Responsive Rules**:
- iPhone SE: Reduce option height to 72pt, smaller quality circle (28pt)
- iPhone Max: Increase option height to 88pt, larger quality circle (36pt)

**Code Reference**: `Views/Practice/PracticeSessionView.swift` (planned)

---

### 6.3 PracticeResultView (练习结果页)
**Purpose**: Show practice results with detailed scoring

**Navigation Bar**:
- Style: Inline
- Left Item: None (can't go back)
- Right Item: Close button (returns to main)
- Title: "练习结果" (Headline)

**Content Area** (Vertical scroll):

1. **Overall Score Section** (40pt from top)
   - Background: Gradient card (White → Background Secondary 5%)
   - Padding: 24pt
   - Corner Radius: 20pt
   - Margin: 16pt horizontal
   - Content:
     - Score Ring: 100pt diameter
       - Stroke: 8pt, Brand Primary
       - Fill: Gradient Brand Primary → Brand Accent
     - Score: Score Label style (24pt Bold), center
     - Grade Label: Below score
       - "优秀" (Success), "良好" (Info), "及格" (Warning), "待提升" (Error)
       - Body style, corresponding color
   - Confetti Animation: If score ≥ 85, show confetti (v2.1)

2. **Dimension Scores** (24pt below overall)
   - Layout: 2×2 grid
   - Spacing: 12pt
   - Each Dimension Card:
     - Background: Background Primary
     - Border: 1pt Background Tertiary
     - Corner Radius: 12pt
     - Padding: 16pt
     - Content:
       - Icon: 24pt SF Symbol, Brand Primary
       - Label: Callout, Text Secondary
       - Score: Title 2, Text Primary
       - Max: "/100" (Caption 1, Text Tertiary)
   - Dimensions:
     - 准确率: "checkmark.circle" icon
     - 质量分: "star.fill" icon
     - 速度分: "timer" icon
     - 综合分: "chart.bar.fill" icon

3. **Performance Details** (24pt below)
   - Container: ContentCard
   - Header: "练习详情" (Title 3, Text Primary)
   - Details List:
     - Total Units: "共完成 8 个单元" (Body)
     - Correct: "答对 7 个" (Body, Success color)
     - Time: "用时 3 分 24 秒" (Body)
     - Average Quality: "平均质量 0.875" (Body)
   - Icon: Inline left, 20pt
   - Spacing: 8pt between items

4. **Mistakes Review** (20pt below, if any mistakes)
   - Header: "错误回顾" (Title 3, Text Primary)
   - Expandable Sections: Each mistake
   - Item Structure:
     - Header: "第 3 单元" (Headline, tap to expand/collapse)
     - Chevron: Right side, rotates when expanded
     - Expanded Content:
       - Original: Quote Body style, Text Primary
       - Your Choice: Body, Error color
       - Correct: Body, Success color

5. **Encouragement Section** (24pt below, v2.1 emotional)
   - Icon: SF Symbol based on performance
     - ≥85: `star.fill` (Brand Accent)
     - 70-84: `hand.thumbsup.fill` (Success)
     - 60-69: `flag.fill` (Warning)
     - <60: `arrow.up.circle.fill` (Info)
   - Message: Dynamic based on score (Title 3, Text Secondary)
     - Examples: "太棒了，继续保持！" / "不错，再接再厉！"

**Bottom Actions** (fixed):
- Layout: Vertical stack, 12pt spacing
- Padding: 16pt + safe area
- Buttons:
  1. "再练一次" Secondary Button
  2. "返回首页" Primary Button

**Share Feature** (v2.0, top right of overall score):
- Button: SF Symbol `square.and.arrow.up`, 24pt
- Share: Screenshot of results + app promotion text

**Responsive Rules**:
- iPhone SE: 1-column grid for dimensions, smaller score ring (80pt)
- iPhone Max: Larger score ring (120pt)

**Code Reference**: `Views/Practice/PracticeResultView.swift` (planned)

---

## 7. Gamification

### 7.1 LevelUpModal (升级弹窗)
**Purpose**: Celebrate user level-up moment

**Modal Style**:
- Presentation: Center modal (not bottom sheet)
- Size: 320pt width, auto height
- Background: White
- Corner Radius: 24pt
- Shadow: Large
- Backdrop: rgba(0, 0, 0, 0.5) with blur

**Content Structure**:

1. **Confetti Background** (v2.1 celebration)
   - Particle system: 30-40 confetti pieces
   - Colors: Brand Primary, Brand Accent, Success
   - Animation: Fall from top, 2s duration
   - Physics: Gravity + random rotation

2. **Level Badge** (top, 32pt from top)
   - Icon: SF Symbol `star.circle.fill`, 80pt
   - Color: Gradient Brand Primary → Brand Accent
   - Glow: Subtle shadow with Brand Accent color
   - Animation: Scale from 0 → 1.2 → 1.0, bounce effect

3. **Achievement Text** (24pt below badge)
   - Title: "恭喜升级！" (Title 1, Text Primary, center)
   - Level Info: "你已达到 Lv.5" (Title 2, Brand Primary, center)
   - Spacing: 8pt between lines

4. **Progress Section** (20pt below text)
   - Label: "当前经验" (Callout, Text Secondary, center)
   - Progress Bar:
     - Width: 240pt
     - Height: 8pt
     - Filled: Brand Primary
     - Background: Background Tertiary
     - Corner Radius: 4pt
     - Center aligned
   - Info: "350 / 500 XP" (Caption 1, Text Tertiary, center, 8pt above bar)

5. **Reward List** (24pt below progress, optional)
   - Header: "升级奖励" (Headline, Text Primary)
   - Items: Bullet list, 2-3 items
   - Icon: SF Symbol `gift.fill`, 16pt, Brand Accent
   - Text: Body, Text Secondary
   - Examples:
     - "解锁新的名句主题"
     - "每日生成次数 +1"

**Action Button**:
- "太好了" Primary Button
- Position: 24pt below content, 20pt from bottom
- Margin: 20pt horizontal
- Tap: Dismiss modal with fade-out

**Animations**:
- Modal Entry: Scale from 0.8 + fade in, spring animation
- Badge: Pulse animation (loop 2 times)
- Confetti: Continuous fall during display
- Exit: Scale to 0.9 + fade out

**Haptic Feedback**:
- On appear: .success notification
- On button tap: .medium impact

**Responsive Rules**:
- iPhone SE: Reduce modal width to 280pt, badge 64pt
- iPhone Max: Keep modal width 320pt (don't enlarge)

**Code Reference**: `Views/Gamification/LevelUpModal.swift` (planned)

---

## 8. Settings & Profile

### 8.1 SettingsView (v2.0 Simplified)
**Purpose**: App configuration and user preferences

**Structure**:
- Navigation Bar: "设置" Title 3
- Content: Grouped List style (iOS native)

**Sections**:

1. **Grade Selection**
   - Picker: "年级" → 小学/初中/高中
   - Style: Navigation link to picker modal

2. **Preferences**
   - Notification toggle (v2.0+)
   - Dark Mode: System/Light/Dark (v2.0+)

3. **About**
   - Version info
   - Privacy policy link
   - Terms of service link

**Code Reference**: `Views/Settings/SettingsView.swift`

---

### 8.2 ProfileStatsView (数据统计页, V2.0)
**Purpose**: User learning statistics and achievements overview

**Navigation Bar**:
- Style: Large
- Title: "学习统计" (Large Title, Text Primary)
- Left Item: Back button

**Content Area** (Vertical scroll):

1. **Summary Cards** (16pt from top)
   - Layout: 2×2 grid
   - Spacing: 12pt
   - Each Card:
     - Background: Gradient (subtle, based on metric type)
     - Corner Radius: 16pt
     - Padding: 16pt
     - Shadow: Small
   - Metrics:
     - Total Study Days: "学习天数 32 天"
     - Generated Paragraphs: "生成文段 45 篇"
     - Practice Sessions: "练习次数 28 次"
     - Average Score: "平均分 82 分"

2. **Weekly Progress Chart** (24pt below)
   - Container: ContentCard
   - Header: "本周进度" (Title 3, Text Primary)
   - Chart: Bar chart, 7 days
     - Bar colors: Brand Primary
     - Height: 160pt
     - Labels: Mon-Sun (Callout, Text Tertiary)

3. **Recent Activities** (24pt below)
   - Header: "最近活动" (Title 3, Text Primary)
   - List: 5-10 activity items
   - Item Structure:
     - Icon: Activity type icon (24pt)
     - Title: Activity name (Headline)
     - Time: Relative time (Caption 1, Text Tertiary)
     - Detail: Optional score or detail (Body, Text Secondary)

**Code Reference**: `Views/Profile/ProfileStatsView.swift` (V2.0 planned)

---

## 9. Universal Pages

### 9.1 ErrorView (通用错误页)
**Purpose**: Display various error states with recovery options

**Layout Structure**:
- Full-screen, centered content
- Background: White

**Content Area** (vertically centered):

1. **Error Illustration**
   - Style: Minimalist line art (v2.1)
   - Size: 160pt × 160pt
   - Different illustrations for error types:
     - Network: Cloud with "X"
     - Server: Server with exclamation mark
     - Not Found: Magnifying glass with "404"
     - Permission: Lock icon

2. **Error Message** (24pt below illustration)
   - Title: Error type (Title 2, Text Primary)
     - Examples: "网络连接失败" / "服务器错误" / "找不到内容"
   - Description: Detailed explanation (Body, Text Secondary)
   - Center aligned

3. **Error Code** (optional, 12pt below message)
   - Text: "错误代码: NET-001" (Caption 1, Text Tertiary)

**Actions** (32pt below message):
- Primary: "重试" Primary Button (for recoverable errors)
- Secondary: "返回首页" Secondary Button
- Margin: 20pt horizontal

**Error Types**:

1. **Network Error**
   - Illustration: Cloud with "X"
   - Title: "网络连接失败"
   - Description: "请检查网络连接后重试"
   - Actions: "重试" + "返回"

2. **Server Error (5XX)**
   - Illustration: Server with exclamation
   - Title: "服务器繁忙"
   - Description: "服务器正在维护，请稍后再试"
   - Actions: "重试" + "返回"

3. **Not Found (404)**
   - Illustration: Magnifying glass "404"
   - Title: "内容不存在"
   - Description: "你查找的内容可能已被删除"
   - Actions: "返回首页"

4. **Permission Error**
   - Illustration: Lock icon
   - Title: "访问受限"
   - Description: "你没有权限访问此内容"
   - Actions: "返回"

**Responsive Rules**:
- iPhone SE: Reduce illustration to 120pt
- iPhone Max: Increase illustration to 180pt

**Code Reference**: `Core/Views/ErrorView.swift` (planned)

---

### 9.2 NoConnectionView (无网络页)
**Purpose**: Offline state indicator

**Layout Structure**:
- Overlay on current content OR full-screen

**Overlay Style** (preferred):
- Position: Top safe area + 8pt
- Background: Warning color with 95% opacity
- Height: 44pt
- Corner Radius: 12pt (if inset from edges)
- Margin: 16pt horizontal
- Shadow: Medium

**Content**:
- Icon: SF Symbol `wifi.slash`, 20pt, White
- Text: "网络已断开" (Callout, White)
- Layout: Horizontal, centered, 8pt spacing

**Auto-dismiss**:
- When network reconnects, show success variant:
  - Background: Success color
  - Icon: `wifi`, checkmark
  - Text: "网络已连接"
  - Duration: 2s, then fade out

**Full-Screen Variant** (when offline for extended period):
- Same as ErrorView with network error type
- Additional: "离线模式" indicator
- Show cached content if available

**Code Reference**: `Core/Views/NoConnectionView.swift` (planned)

---

### 9.3 LoadingView (通用加载页)
**Purpose**: Full-screen loading state for major operations

**Layout Structure**:
- Full-screen overlay
- Background: White with 90% opacity OR solid White
- Non-dismissible

**Content Area** (vertically centered):

1. **Loading Animation**
   - Option A: Lottie animation (if available)
     - Size: 120pt × 120pt
     - Style: Minimal, Brand Primary colors
   - Option B: iOS native activity indicator
     - Size: Large
     - Color: Brand Primary

2. **Loading Text** (24pt below animation)
   - Text: "加载中..." (Title 3, Text Secondary)
   - Optional: Dynamic message based on operation
   - Center aligned

3. **Progress Indicator** (optional, 16pt below text)
   - Linear progress bar (if determinate)
   - Width: 200pt
   - Height: 4pt
   - Style: Same as GenerationView progress

**Variants**:
- Short: For <2s operations, simpler style
- Long: For >2s operations, add cancel button

**Code Reference**: `Core/Views/LoadingView.swift` (planned)

---

### 9.4 MainTabView (主标签栏, V1.0)
**Purpose**: Main navigation container with tab bar

**Tab Bar Style**:
- Position: Bottom, above safe area
- Background: Blur material (ultraThinMaterial)
- Height: 56pt + safe area
- Separator: 1pt line, Background Tertiary

**Tabs** (4 tabs for V1.0):

1. **Home (名句)**
   - Icon: SF Symbol `book.fill`
   - Label: "名句" (Caption 1)
   - Destination: QuoteListView

2. **Practice (练习)**
   - Icon: SF Symbol `brain.head.profile`
   - Label: "练习"
   - Destination: Practice history / start new

3. **Profile (我的)**
   - Icon: SF Symbol `person.fill`
   - Label: "我的"
   - Destination: User profile summary

4. **Settings (设置)**
   - Icon: SF Symbol `gearshape.fill`
   - Label: "设置"
   - Destination: SettingsView

**Tab Style**:
- Default State:
  - Icon: 24pt, Text Tertiary
  - Label: Text Tertiary
- Selected State:
  - Icon: 24pt, Brand Primary
  - Label: Brand Primary
  - Background: Brand Primary 8% opacity, 40pt diameter circle (behind icon)
- Animation: Scale icon 0.9 → 1.1 → 1.0 on selection (v2.1)

**Badge** (optional, for notifications):
- Position: Top-right of icon
- Size: 18pt × 18pt (or auto width for numbers)
- Background: Error color
- Text: White, Caption 2 Bold
- Corner Radius: 9pt (circular)

**Responsive Rules**:
- iPhone SE: Reduce icon to 22pt
- Landscape: Tab bar height remains same

**Code Reference**: `ContentView.swift` (main entry, already implemented in prototype)

---

## 10. Page Flow Summary

**Complete User Journey** (V1.0):

```
App Launch
  ↓
SplashView (1.1)
  ↓
OnboardingView (1.2) [First time only]
  ↓
AuthEmailView (2.1) [If not logged in]
  ↓
AuthVerifyCodeView (2.2)
  ↓
AuthGradeView (2.3) [First time only]
  ↓
MainTabView (9.4) → QuoteListView (3.1) [Home Tab]
  ↓
QuoteDetailView (3.2) [Tap quote]
  ↓
SelectionView (4.1) [Tap "开始学习"]
  ↓
SelectionProgressView (4.2) [After 3+ rounds]
  ↓
GenerationView (5.1) [Tap "开始生成"]
  ↓
GenerationResultView (5.2) [Generation complete]
  ↓
PracticeIntroView (6.1) [Tap "开始练习"]
  ↓
PracticeSessionView (6.2) [Tap "开始练习"]
  ↓
PracticeResultView (6.3) [Complete all units]
  ↓
LevelUpModal (7.1) [If level up triggered]
  ↓
Back to MainTabView / QuoteListView
```

**Alternative Flows**:
- Search: QuoteListView → QuoteSearchView (3.3)
- Settings: MainTabView → SettingsView (8.1)
- Stats: MainTabView → ProfileStatsView (8.2) [V2.0]
- Errors: Any page → ErrorView (9.1) / NoConnectionView (9.2)

---

## Interaction & Animation

Animation principles create personality and provide feedback without overwhelming users.

### Animation Principles (v2.1 Youthful Energy)
- **Lightweight**: Subtle, not distracting
- **Natural**: Physics-based (spring animations)
- **Purposeful**: Every animation communicates state or guides attention
- **Performant**: 60fps target, avoid heavy shadows during animation

### Button Interactions
```swift
// Press State
.scaleEffect(isPressed ? 0.95 : 1.0)
.animation(.easeInOut(duration: 0.1), value: isPressed)

// Release/Spring Back
.animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)

// Haptic Feedback
UIImpactFeedbackGenerator(style: .medium).impactOccurred()
```

### Page Transitions
```
Push Navigation:
- Direction: Slide left
- Duration: 0.35s
- Easing: cubic-bezier(0.25, 0.1, 0.25, 1) [iOS standard]

Pop Navigation:
- Direction: Slide right
- Duration: 0.35s
- Same easing

Modal Presentation:
- Style: Slide up + fade in
- Duration: 0.4s
- Spring: damping 0.8, response 0.35
- Backdrop: Fade in simultaneously, 0.3s
```

### Loading States
```
Skeleton Screens (v2.1 - Modern):
- Shimmer animation: Linear gradient moves left to right
- Duration: 1.5s continuous
- Colors: Background Secondary → White → Background Secondary
- Usage: List placeholders during data loading

Progress Indicators:
- Use iOS native ProgressView for determinate progress
- Use system spinner for indeterminate

Success Moments:
- Checkmark: Scale from 0 → 1.2 → 1.0, spring animation
- Haptic: .success notification feedback
- Duration: 0.5s total
```

### Delightful Moments (v2.1 Emotional Design)

**Level Up Animation**:
- Confetti particles: 20-30 particles
- Colors: Brand Accent, Brand Primary, Success
- Physics: Emit from center, gravity + random velocity
- Duration: 2s, auto-cleanup
- Trigger: After experience gain pushes user to new level

**Perfect Score (100)**:
- Star burst: 8 rays from score ring
- Color: Brand Accent with glow
- Scale: 0 → 1.5 → 1.0
- Rotation: 360° during scale
- Duration: 0.8s

**Streak Milestone**:
- Coin collect animation: Slide + rotate + scale
- Sound: Optional subtle chime
- Usage: 7-day, 30-day practice streaks (v2.0+)

### Reduce Motion Support
When user enables "Reduce Motion" in iOS Settings:
- Disable spring animations → use simple fade
- Disable particle effects (confetti, star burst)
- Keep essential feedback: scale on press, checkmarks
- Maintain state changes, just simplify transitions

---

## Accessibility & Quality Standards

### iOS Accessibility Compliance

**VoiceOver Support**:
- All interactive elements must have `.accessibilityLabel()`
- Card structure should use semantic ordering:
  ```swift
  .accessibilityElement(children: .combine)
  .accessibilityLabel("开始学习关于\(author)的名句，\(quoteText)")
  ```
- Hide decorative elements: `.accessibilityHidden(true)`
- Button labels should be action-oriented: "开始学习" not "学习按钮"

**Dynamic Type**:
- All text uses semantic styles (`.font(.body)`, `.font(.headline)`)
- Text containers must allow expansion with font size
- Test at:
  - Default (ContentSizeCategory.large)
  - Largest (ContentSizeCategory.xxxLarge)
- Maximum 2 lines before truncation, then expand vertically

**Touch Targets**:
- Minimum: 44×44pt (Apple HIG requirement)
- Even if visual element is smaller (e.g., icon 20pt), expand hit area:
  ```swift
  .frame(width: 44, height: 44)
  .contentShape(Rectangle())
  ```

**Color Contrast**:
All text meets WCAG 2.1 standards:

| Combination | Ratio | Standard |
|-------------|-------|----------|
| Text Primary on White | 21:1 | AAA |
| Text Secondary on White | 5.8:1 | AA |
| Brand Primary on White | 8.6:1 | AAA |
| White on Brand Primary | 8.6:1 | AAA |

Test tool: Use Figma's built-in contrast checker or [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)

**Motion Sensitivity**:
- Check `UIAccessibility.isReduceMotionEnabled`
- Provide non-animated alternatives for all decorative animations
- Keep functional animations (e.g., page transitions) but simplify

---

## Dark Mode (v2.0 - Future Enhancement)

While v1.0 focuses on Light Mode, the design system anticipates Dark Mode support.

**Background Adaptations**:
```
Background Primary: #000000 (Pure Black)
Background Secondary: #1C1C1E (iOS System Dark Secondary)
Background Tertiary: #2C2C2E (iOS System Dark Tertiary)
```

**Brand Colors**: Remain unchanged (sufficient contrast on dark)

**Text Adaptations**:
```
Text Primary: #FFFFFF
Text Secondary: #AEAEB2 (iOS System Gray)
Text Tertiary: #636366 (iOS System Gray 2)
```

**Shadows → Glows**:
- Shadows don't work on dark backgrounds
- Replace with subtle inner glow or brighter borders
- Example: Card border becomes 1pt rgba(255,255,255,0.1)

---

## Code Mapping Reference

This section maps Figma designs to existing SwiftUI components in the prototype.

| Design Component | SwiftUI File | Status |
|------------------|--------------|--------|
| Primary Button | `Components/DesignButton.swift` | ✅ Implemented |
| TextField | `Components/DesignTextField.swift` | ✅ Implemented |
| Modal | `Components/DesignModal.swift` | ✅ Implemented |
| Toast | `Components/DesignToast.swift` | ✅ Implemented |
| QuoteCard | `Views/Quote/QuoteCard.swift` | ✅ Implemented |
| Colors | `DesignTokens/Colors.swift` | ✅ Implemented |
| Typography | `DesignTokens/Typography.swift` | ✅ Implemented |
| Layout | `DesignTokens/Layout.swift` | ✅ Implemented |
| Glass Material | `DesignTokens/GlassMaterial.swift` | ✅ Implemented |

**Versioning Note**:
- Items marked "Core Locked" map 1:1 to existing code
- Items marked "v2.1 Enhancement" are design proposals for future implementation
- When implementing v2.1 features, update this table

---

## Quality Checklist for Figma Make Outputs

When Figma Make generates designs based on this guideline, verify:

**Visual Consistency**:
- [ ] All colors match defined tokens (no hardcoded values)
- [ ] Typography uses SF Pro with correct weights
- [ ] Corner radii match specified values (8/12/20/28pt)
- [ ] Shadows are ultra-light (5-12% opacity)

**Layout**:
- [ ] Responsive rules applied for SE/Standard/Max
- [ ] Safe area insets respected (top/bottom)
- [ ] Touch targets minimum 44×44pt
- [ ] Consistent spacing (multiples of 4pt)

**Components**:
- [ ] Buttons follow variant specifications
- [ ] Cards use Instagram Post style for quotes
- [ ] Modals have 28pt top corner radius
- [ ] Progress indicators match iOS native style

**Interaction**:
- [ ] Button states defined (default/pressed/disabled)
- [ ] Animation parameters specified (duration, easing)
- [ ] Loading states included (skeleton/spinner)
- [ ] Error states designed (empty/failed)

**Accessibility**:
- [ ] Color contrast meets WCAG AA (4.5:1 minimum)
- [ ] Text supports Dynamic Type
- [ ] Touch targets adequate size
- [ ] Reduce Motion alternatives considered

**Youthful Energy (v2.1)**:
- [ ] Large corner radii (20pt for cards)
- [ ] Micro-interactions specified (bounce, spring)
- [ ] Illustrations in empty states
- [ ] Warm color accents (Brand Accent used appropriately)

---

## Version History

**v2.2 (2025-10-15)** - Complete Page Templates
- Added all 20+ page templates for V1.0 development
- Splash & Onboarding (2 pages)
- Authentication Flow (3 pages: Email/VerifyCode/Grade)
- Quote Module (3 pages: List/Detail/Search)
- Selection Flow (2 pages: Selection/Progress)
- Generation Module (2 pages: Generating/Result)
- Practice Module (3 pages: Intro/Session/Result)
- Gamification (1 page: LevelUp modal)
- Settings & Profile (2 pages: Settings/Stats)
- Universal Pages (4 pages: Error/NoConnection/Loading/MainTab)
- Added complete user journey flow diagram
- Each page includes layout structure, responsive rules, and animations

**v2.1 (2025-10-15)** - Youthful Enhancement
- Increased card corner radius: 16pt → 20pt
- Added Score Label with SF Pro Rounded
- Specified micro-interactions (bounce, spring)
- Added illustration guidelines for empty states
- Enhanced button shadows (Medium for Primary)
- Added delightful moment animations (confetti, star burst)
- Gradient enhancements for emotional moments

**v2.0 (2025-10-12)** - Initial Design System
- Core design tokens defined (colors, typography, layout)
- Five button variants specified
- QuoteCard Instagram style established
- Three responsive breakpoints (SE/Standard/Max)
- Accessibility standards documented

---

## Additional Resources

**Design References**:
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [iOS Design Resources](https://developer.apple.com/design/resources/)
- [SF Symbols App](https://developer.apple.com/sf-symbols/)

**SwiftUI Documentation**:
- [SwiftUI Views](https://developer.apple.com/documentation/swiftui/views)
- [Dynamic Type](https://developer.apple.com/documentation/uikit/uifont/scaling_fonts_automatically)
- [Accessibility Modifiers](https://developer.apple.com/documentation/swiftui/view-accessibility)

**Project Documentation**:
- README.md - Project overview
- DEV_PLAN.md - Development roadmap
- docs/DESIGN_SYSTEM.md - Extended design system documentation

---

**End of Guidelines**

For questions or design system updates, refer to the project GitHub repository or contact the design team.

