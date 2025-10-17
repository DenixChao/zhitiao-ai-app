# Bug 报告归档

此目录用于归档项目中发现的重要 Bug 及其修复方案，作为团队知识库和培训材料。

---

## 目录结构

每个 Bug 报告应包含：
- 📋 **问题概述**：简洁描述问题表现
- 🔍 **根本原因分析**：深入的技术分析
- 🛠️ **诊断过程**：完整的排查步骤
- ✅ **修复方案**：具体的解决方法
- 🚫 **预防措施**：避免复发的规则和检查
- 📚 **经验教训**：技术和流程层面的反思

---

## Bug 报告列表

### 🔴 Critical

| 日期 | 标题 | 影响范围 | 状态 |
|------|------|---------|------|
| 2025-10-17 | [Xcode 15 文件重复引用导致构建失败](2025-10-17-XCODE15-DUPLICATE-FILES.md) | iOS 构建系统 | ✅ 已解决 |

### 🟡 Medium

*暂无*

### 🟢 Low

*暂无*

---

## 创建新的 Bug 报告

### 命名规范

```
YYYY-MM-DD-{CATEGORY}-{BRIEF-DESCRIPTION}.md
```

**示例**：
- `2025-10-17-XCODE15-DUPLICATE-FILES.md`
- `2025-11-01-API-TIMEOUT-ISSUE.md`
- `2025-12-15-MEMORY-LEAK-QUOTEVIEW.md`

### 类别标签

- `XCODE` - Xcode 相关问题
- `API` - 后端接口问题
- `UI` - 用户界面问题
- `PERFORMANCE` - 性能问题
- `MEMORY` - 内存管理问题
- `DATA` - 数据处理问题
- `NETWORK` - 网络问题
- `SECURITY` - 安全问题

### 模板

复制 [2025-10-17-XCODE15-DUPLICATE-FILES.md](2025-10-17-XCODE15-DUPLICATE-FILES.md) 作为模板，调整各部分内容。

---

## 使用指南

### 查找相关 Bug

```bash
# 按关键词搜索
grep -r "Multiple commands" docs/BUG_REPORTS/

# 按类别浏览
ls docs/BUG_REPORTS/*XCODE*.md
ls docs/BUG_REPORTS/*API*.md
```

### 引用 Bug 报告

在其他文档或代码注释中引用时：

```markdown
// 参考 Bug Report: docs/BUG_REPORTS/2025-10-17-XCODE15-DUPLICATE-FILES.md
```

```swift
// ⚠️ 警告：不要手动添加文件到 Xcode 项目
// 详见: docs/BUG_REPORTS/2025-10-17-XCODE15-DUPLICATE-FILES.md
```

---

## 维护说明

1. **定期审查**：每季度审查 Bug 报告的有效性
2. **更新状态**：如果问题复发或解决方案过时，及时更新
3. **知识分享**：在团队会议中分享关键 Bug 的经验教训
4. **归档策略**：已解决超过一年的 Bug 报告可移至 `ARCHIVE/` 子目录

---

## 相关文档

- [项目变更日志](../CHANGELOG.md)
- [iOS 开发规范](../IOS_DEVELOPMENT_GUIDELINES.md)
- [开发计划](../../DEV_PLAN.md)

---

**最后更新**：2025-10-17

