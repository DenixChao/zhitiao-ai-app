# iOS 开发规范与最佳实践

**版本**：v1.0.0  
**最后更新**：2025-10-17  
**适用范围**：纸条AI练笔 iOS 项目  
**Xcode 版本**：15.0+

---

## 目录

1. [项目结构管理](#项目结构管理)
2. [Xcode 项目配置](#xcode-项目配置)
3. [文件管理规范](#文件管理规范)
4. [代码组织](#代码组织)
5. [构建与调试](#构建与调试)
6. [版本控制](#版本控制)
7. [常见问题排查](#常见问题排查)

---

## 项目结构管理

### 标准目录结构

```
ZhitiaoPrototype/
├── Assets.xcassets/          # 资源文件
├── Components/               # 可复用组件
│   ├── UI/                  # 基础UI组件
│   └── Design*.swift        # 设计系统组件
├── DesignTokens/            # 设计令牌
│   ├── Colors.swift
│   ├── Typography.swift
│   ├── Layout.swift
│   └── GlassMaterial.swift
├── Models/                  # 数据模型
├── Views/                   # 视图层
│   ├── Auth/
│   ├── Quote/
│   ├── Practice/
│   ├── Generation/
│   ├── Settings/
│   └── State/
├── Navigation/              # 导航逻辑
│   └── Router.swift
├── Utils/                   # 工具类
├── Mocks/                   # Mock数据
└── ZhitiaoPrototypeApp.swift  # 应用入口
```

### 目录命名规范

- **文件夹名称**：使用大驼峰（PascalCase）
- **分组逻辑**：按功能模块划分，而非文件类型
- **深度限制**：目录层级不超过 3 层

---

## Xcode 项目配置

### ObjectVersion 77 规范 🔴 Critical

> **重要**：本项目使用 Xcode 15+ 的 ObjectVersion 77，必须遵循以下规范。

#### 什么是 ObjectVersion 77

Xcode 15 引入的新项目文件格式，使用 `PBXFileSystemSynchronizedRootGroup` 自动同步文件系统中的文件。

```swift
// project.pbxproj
objectVersion = 77;  // Xcode 15+ 新格式

/* Begin PBXFileSystemSynchronizedRootGroup section */
8C57987B2E9AE35E00DCEFDC /* ZhitiaoPrototype */ = {
    isa = PBXFileSystemSynchronizedRootGroup;
    path = ZhitiaoPrototype;
    sourceTree = "<group>";
};
```

#### 关键特性

1. **自动文件同步**：
   - 文件系统中的所有文件自动添加到项目
   - 无需手动管理 `PBXBuildFile` 和 `PBXFileReference`
   - 新建、删除、重命名文件时 Xcode 自动检测

2. **与旧版本不兼容**：
   - ❌ 不能与手动文件引用混用
   - ❌ 降级到 Xcode 14 后可能出现问题
   - ✅ 必须全面采用自动同步模式

#### 强制规则

##### 规则 1：禁止手动添加文件 ❌

```
❌ 错误操作：
1. 右键项目 → "Add Files to..."
2. File → Add Files to "ZhitiaoPrototype"...
3. 拖拽文件到 Xcode 项目导航器

❌ 后果：
- 创建重复的文件引用
- 触发 "Multiple commands produce" 错误
- 项目无法构建
```

##### 规则 2：正确的文件创建方式 ✅

**方法 A：在 Xcode 内创建（推荐）**

```
1. 右键目标文件夹 → New File...
2. 选择模板 → Next
3. 保存到正确的物理目录
4. ✅ Xcode 自动检测并添加到项目
```

**方法 B：在文件系统创建**

```bash
# 1. 在终端创建文件
$ touch ZhitiaoPrototype/Components/NewComponent.swift

# 2. 打开文件并编辑
$ open ZhitiaoPrototype/Components/NewComponent.swift

# 3. Xcode 自动检测（通常在几秒内）
# 无需任何手动操作！
```

**方法 C：通过模板脚本创建**

```bash
# 创建标准 View 文件
$ ./scripts/create_view.sh MyNewView

# 脚本会：
# 1. 创建文件在正确的目录
# 2. 填充模板代码
# 3. Xcode 自动同步
```

##### 规则 3：删除文件的正确方式 ✅

```
❌ 错误：直接在 Xcode 中 Delete（会留下引用）

✅ 正确：
1. 在 Xcode 项目导航器中选择文件
2. 右键 → Delete
3. 选择 "Move to Trash"（不是 "Remove Reference"）
4. Xcode 自动清理引用
```

##### 规则 4：重命名文件的正确方式 ✅

```
✅ 方法 1（推荐）：
1. 在 Xcode 中选择文件
2. 右键 → Rename
3. 输入新名称
4. Xcode 自动更新所有引用

✅ 方法 2：
1. 在文件系统中重命名（Finder/Terminal）
2. Xcode 自动检测变化
3. 手动更新代码中的 import 语句
```

### 项目配置检查清单

#### 新文件添加后必查

```bash
cd ios/ZhitiaoPrototype

# 1. 确认 ObjectVersion
grep "objectVersion" ZhitiaoPrototype.xcodeproj/project.pbxproj
# 期望: objectVersion = 77;

# 2. 确认无手动 PBXBuildFile
awk '/Begin PBXBuildFile section/,/End PBXBuildFile section/' \
    ZhitiaoPrototype.xcodeproj/project.pbxproj
# 期望: 只有 section 标记，无其他内容

# 3. 确认无手动 PBXFileReference
awk '/Begin PBXFileReference section/,/End PBXFileReference section/' \
    ZhitiaoPrototype.xcodeproj/project.pbxproj
# 期望: 只有 section 标记，无其他内容
```

#### CI/CD 自动检查

在 `.github/workflows/ios-build.yml` 中添加：

```yaml
- name: 检查项目文件完整性
  run: |
    cd ios/ZhitiaoPrototype
    
    # 检测 ObjectVersion 77 项目中的手动引用
    if grep -q "objectVersion = 77" ZhitiaoPrototype.xcodeproj/project.pbxproj; then
      echo "检测到 ObjectVersion 77 项目"
      
      # 检查是否存在手动 PBXBuildFile
      BUILD_FILE_COUNT=$(awk '/Begin PBXBuildFile section/,/End PBXBuildFile section/ {print}' \
        ZhitiaoPrototype.xcodeproj/project.pbxproj | grep -c "\.swift in Sources" || true)
      
      if [ "$BUILD_FILE_COUNT" -gt 0 ]; then
        echo "❌ 错误: 检测到 $BUILD_FILE_COUNT 个手动文件引用"
        echo "ObjectVersion 77 项目不应包含手动 PBXBuildFile"
        echo "请参考 docs/IOS_DEVELOPMENT_GUIDELINES.md"
        exit 1
      fi
      
      echo "✅ 项目配置检查通过"
    fi
```

---

## 文件管理规范

### Swift 文件命名

```swift
// ✅ 正确
UserProfileView.swift          // 视图
AuthenticationService.swift    // 服务
QuoteModel.swift              // 模型
NetworkManager.swift          // 管理器

// ❌ 错误
userprofile.swift             // 全小写
User_Profile_View.swift       // 下划线分隔
userProfileView.swift         // 小驼峰（应用于变量，不是文件名）
```

### 文件内容组织

```swift
//
//  QuoteListView.swift
//  ZhitiaoPrototype
//
//  Created by [Name] on [Date].
//

import SwiftUI

// MARK: - Main View
struct QuoteListView: View {
    // MARK: - Properties
    @Binding var navigationPath: NavigationPath
    let onSearchTap: () -> Void
    @State private var quotes: [Quote] = []
    
    // MARK: - Body
    var body: some View {
        // 视图实现
    }
    
    // MARK: - Private Methods
    private func loadQuotes() {
        // 实现
    }
}

// MARK: - Preview
#Preview {
    QuoteListView(
        navigationPath: .constant(NavigationPath()),
        onSearchTap: { }
    )
}
```

### 资源文件管理

#### Assets.xcassets 结构

```
Assets.xcassets/
├── AppIcon.appiconset/
├── AccentColor.colorset/
├── Images/
│   ├── Onboarding/
│   ├── Quotes/
│   └── Practice/
└── Colors/
    ├── BrandPrimary.colorset/
    └── BackgroundSecondary.colorset/
```

#### 图片资源规范

- **命名**：使用小驼峰，清晰描述用途
  ```
  iconSearch.png
  bgGradientPrimary.png
  imgQuotePlaceholder.png
  ```

- **尺寸**：提供 @1x, @2x, @3x 三种尺寸
- **格式**：
  - 图标和插图：PDF（矢量）
  - 照片：PNG 或 JPEG
  - 背景：PNG with transparency

---

## 代码组织

### SwiftUI 组件结构

```swift
struct MyView: View {
    // 1. 属性注入（按依赖类型分组）
    // MARK: - Bindings
    @Binding var navigationPath: NavigationPath
    
    // MARK: - Closures
    let onTap: () -> Void
    
    // MARK: - State
    @State private var isLoading = false
    @State private var errorMessage: String?
    
    // MARK: - Environment
    @Environment(\.colorScheme) private var colorScheme
    
    // 2. 主视图
    var body: some View {
        content
            .navigationTitle("标题")
            .toolbar { toolbarContent }
    }
    
    // 3. 子视图（按使用顺序）
    @ViewBuilder
    private var content: some View {
        // 实现
    }
    
    @ViewBuilder
    private var toolbarContent: some ToolbarContent {
        // 实现
    }
    
    // 4. 辅助方法
    private func loadData() {
        // 实现
    }
}
```

### Design Tokens 使用

```swift
// ✅ 正确：使用 Design Tokens
Text("欢迎")
    .font(.title)
    .foregroundColor(.brandPrimary)
    .padding(Space.l)

// ❌ 错误：硬编码值
Text("欢迎")
    .font(.system(size: 24, weight: .bold))
    .foregroundColor(Color(red: 0.67, green: 0.11, blue: 0.13))
    .padding(16)
```

### 组件复用原则

```swift
// ✅ 正确：提取可复用组件
struct SearchBar: View {
    let placeholder: String
    let onTap: () -> Void
    
    var body: some View {
        // 实现
    }
}

// 使用
SearchBar(placeholder: "搜索...", onTap: handleSearch)

// ❌ 错误：重复代码
// 在多个 View 中复制粘贴相同的搜索栏代码
```

---

## 构建与调试

### 构建配置

#### Debug 模式

```swift
// 在 Debug 模式启用额外的日志
#if DEBUG
print("🐛 [Debug] User tapped quote: \(quote.id)")
#endif

// 使用 Mock 数据
#if DEBUG
let quotes = MockData.quotes
#else
let quotes = await QuoteService.fetchQuotes()
#endif
```

#### Release 模式

- ✅ 移除所有 print 语句
- ✅ 禁用调试功能
- ✅ 优化图片资源
- ✅ 启用代码混淆（如需要）

### 常见构建错误

#### 1. "Multiple commands produce" 错误

**原因**：ObjectVersion 77 项目中存在手动文件引用

**解决方案**：
```bash
# 参考 Bug Report 文档
open docs/BUG_REPORTS/2025-10-17-XCODE15-DUPLICATE-FILES.md

# 或使用修复脚本（如果提供）
python3 scripts/fix_duplicate_files.py
```

#### 2. "Cannot find type/module" 错误

**诊断**：
```bash
# 检查文件是否在项目中
find ZhitiaoPrototype -name "MissingFile.swift"

# 检查 import 语句
grep -r "import MissingModule" ZhitiaoPrototype
```

**解决**：
- 确认文件存在于正确的目录
- 检查 import 语句拼写
- 清理构建：Product → Clean Build Folder (⇧⌘K)

#### 3. Swift Compiler 错误

**快速修复**：
```bash
# 1. 清理 DerivedData
rm -rf ~/Library/Developer/Xcode/DerivedData/*

# 2. 清理构建文件夹
# 在 Xcode: Product → Clean Build Folder (⇧⌘K + ⌥)

# 3. 重新构建
# 在 Xcode: Product → Build (⌘B)
```

### 性能优化

#### 编译时间优化

```swift
// ✅ 类型推断优化
let color: Color = .brandPrimary  // 显式类型

// ❌ 编译器需要推断
let color = Color.brandPrimary
```

#### 运行时性能

```swift
// ✅ 使用 LazyVStack 处理长列表
LazyVStack {
    ForEach(quotes) { quote in
        QuoteCard(quote: quote)
    }
}

// ❌ 一次性加载所有项
VStack {
    ForEach(quotes) { quote in
        QuoteCard(quote: quote)
    }
}
```

---

## 版本控制

### .gitignore 配置

```gitignore
# Xcode
*.xcodeproj/*
!*.xcodeproj/project.pbxproj
!*.xcodeproj/xcshareddata/
!*.xcodeproj/project.xcworkspace/
*.xcworkspace/*
!*.xcworkspace/contents.xcworkspacedata

# 构建产物
DerivedData/
build/

# 用户设置
*.xcuserstate
xcuserdata/

# CocoaPods/SPM
Pods/
.build/

# 临时文件
*.swp
*~
.DS_Store
```

### Git 提交规范

```bash
# ✅ 正确的提交信息
git commit -m "feat(iOS): 添加搜索栏组件"
git commit -m "fix(iOS): 修复 QuoteListView 中的内存泄漏"
git commit -m "refactor(iOS): 重构导航逻辑使用 Router 模式"

# ❌ 不清晰的提交信息
git commit -m "更新"
git commit -m "修复bug"
git commit -m "WIP"
```

### 分支管理

```bash
# 功能开发
git checkout -b feature/ios-search-bar

# Bug 修复
git checkout -b fix/ios-duplicate-files-error

# 重构
git checkout -b refactor/ios-navigation-system
```

---

## 常见问题排查

### 检查清单

#### 项目无法构建

```bash
□ 清理 DerivedData
□ 清理 Build Folder (⇧⌘K + ⌥)
□ 重启 Xcode
□ 检查 Xcode 版本 (需要 15.0+)
□ 检查项目配置（参考上文"项目配置检查清单"）
□ 查看完整构建日志
```

#### Xcode 卡顿/崩溃

```bash
# 清理所有缓存
rm -rf ~/Library/Developer/Xcode/DerivedData/*
rm -rf ~/Library/Caches/com.apple.dt.Xcode/*

# 重置 Xcode 设置
defaults delete com.apple.dt.Xcode
```

#### Git 冲突（project.pbxproj）

```bash
# ⚠️ 注意：ObjectVersion 77 项目很少出现此问题
# 因为不再手动管理文件引用

# 如果确实发生冲突：
git checkout --theirs ZhitiaoPrototype.xcodeproj/project.pbxproj
git add ZhitiaoPrototype.xcodeproj/project.pbxproj

# 或
git checkout --ours ZhitiaoPrototype.xcodeproj/project.pbxproj
git add ZhitiaoPrototype.xcodeproj/project.pbxproj

# 然后手动验证项目配置
```

### 调试技巧

#### 打印调试

```swift
// 使用自定义 log 函数
func logDebug(_ message: String, file: String = #file, line: Int = #line) {
    #if DEBUG
    let fileName = (file as NSString).lastPathComponent
    print("🐛 [\(fileName):\(line)] \(message)")
    #endif
}

// 使用
logDebug("User tapped quote: \(quote.id)")
```

#### 断点调试

- 条件断点：右键断点 → Edit Breakpoint → Condition
- 日志断点：右键断点 → Edit Breakpoint → Add Action → Log Message
- 符号断点：⌘⌥/ → + → Symbolic Breakpoint

---

## 团队协作

### Code Review 重点

#### 必查项

- [ ] 是否遵循 ObjectVersion 77 规范
- [ ] 是否使用 Design Tokens
- [ ] 是否有硬编码值
- [ ] 是否有内存泄漏风险
- [ ] 是否有性能问题
- [ ] 代码是否可测试
- [ ] 是否有足够的注释

#### 优秀实践

```swift
// ✅ 优秀：清晰的组件边界和职责
struct QuoteCard: View {
    let quote: Quote
    let onTap: () -> Void
    
    var body: some View {
        // 只负责展示，不处理业务逻辑
    }
}

// ❌ 避免：职责混乱
struct QuoteCard: View {
    @State private var quote: Quote
    
    var body: some View {
        // 既负责展示，又处理数据获取、状态管理
    }
}
```

### 知识分享

- 📚 定期分享 iOS 开发技巧
- 📝 记录遇到的问题和解决方案（Bug Reports）
- 🎯 建立最佳实践案例库
- 🔄 持续更新本文档

---

## 参考资源

### Apple 官方

- [Swift Style Guide](https://swift.org/documentation/api-design-guidelines/)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Xcode Documentation](https://developer.apple.com/documentation/xcode)

### 内部文档

- [Bug Report: Xcode 15 文件重复引用](BUG_REPORTS/2025-10-17-XCODE15-DUPLICATE-FILES.md)
- [设计系统文档](DESIGN_SYSTEM.md)
- [API 规范](API_SPECS/)

### 社区资源

- [Point-Free](https://www.pointfree.co/) - SwiftUI 深度教程
- [Hacking with Swift](https://www.hackingwithswift.com/) - Swift 学习资源
- [Swift by Sundell](https://www.swiftbysundell.com/) - 最佳实践

---

## 文档更新日志

| 日期 | 版本 | 更新内容 | 作者 |
|------|------|---------|------|
| 2025-10-17 | v1.0.0 | 初始版本，基于 Xcode 15 ObjectVersion 77 规范 | AI Assistant |

---

**维护说明**：本文档应随项目演进持续更新。如有疑问或建议，请提交 Issue 或 Pull Request。

