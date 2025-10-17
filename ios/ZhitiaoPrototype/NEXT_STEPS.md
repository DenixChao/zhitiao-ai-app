# 下一步行动指南

**当前状态**：✅ 代码 100% 完成，⏳ 验收 0% 完成  
**目标**：在 5 分钟内完成基础验收，确认应用可运行

---

## 立即执行（5 分钟）

### 1️⃣ 打开 Xcode 工程（30 秒）

```bash
cd /Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype
open ZhitiaoPrototype.xcodeproj
```

**等待 Xcode 启动**（约 10 秒）

---

### 2️⃣ 清理构建（30 秒）

在 Xcode 中：

1. 菜单栏 → **Product** → **Clean Build Folder**
2. 或按快捷键：**Shift+Cmd+K**
3. 等待清理完成（约 5 秒）

---

### 3️⃣ 编译项目（1 分钟）

1. 菜单栏 → **Product** → **Build**
2. 或按快捷键：**Cmd+B**
3. 等待编译完成（首次约 20-30 秒）

**检查结果**：
- ✅ **成功**：顶部显示 **"Build Succeeded"** → 继续下一步
- ❌ **失败**：查看错误信息 → 见下方"故障排查"

---

### 4️⃣ 运行应用（1 分钟）

1. **选择目标设备**：
   - Xcode 顶部 → 点击设备选择器
   - 选择 **"iPhone 15"**（或任意 iOS 16+ 模拟器）

2. **启动应用**：
   - 菜单栏 → **Product** → **Run**
   - 或按快捷键：**Cmd+R**
   - 等待启动（约 10-20 秒）

**检查结果**：
- ✅ **成功**：模拟器打开，看到登录页 → 继续下一步
- ❌ **失败**：应用崩溃或无法启动 → 见下方"故障排查"

---

### 5️⃣ 快速体验（2 分钟）

#### 登录
1. 输入邮箱：`test@example.com`
2. 点击 **"发送验证码"**（等待 1 秒）
3. 输入验证码：`123456`
4. 点击 **"登录"**（等待 1 秒）
5. ✅ **成功进入名句列表页**

#### 浏览名句
1. 滑动浏览 20 条名句
2. 点击任意名句卡片

#### 生成文段
1. 选择 "积极向上" → 点击 **"下一步"**
2. 选择 "第一人称" → 点击 **"下一步"**
3. 选择 "细腻描写" → 点击 **"生成文段"**（等待 2 秒）
4. ✅ **看到生成结果页（评分 82 分）**

---

## ✅ 验收结论

如果上述 5 个步骤全部成功：

**恭喜！V1-TASK-PROTO 基础验收通过！ 🎉**

接下来：
- [ ] 填写 `VERIFICATION_CHECKLIST.md`（完整验收，30 分钟）
- [ ] 配置 InjectionIII（热加载，5 分钟）
- [ ] 开始 V1-TASK000（Design System）或并行进行

---

## ❌ 故障排查

### 问题 1：编译失败 - "Cannot find type 'Item' in scope"

**原因**：Xcode 缓存问题

**解决**：
1. 在 Xcode 左侧 **Project Navigator** 中查找 `Item.swift`
2. 如果存在 `Item.swift`：
   - 右键点击 `Item.swift` → **"Delete"** → 选择 **"Move to Trash"**
3. 清理 DerivedData：
   ```bash
   rm -rf ~/Library/Developer/Xcode/DerivedData
   ```
4. 在 Xcode 中：Product → Clean Build Folder（Shift+Cmd+K）
5. 重新编译（Cmd+B）

### 问题 2：编译失败 - "Cannot find 'XXX' in scope"

**原因**：文件未添加到 Xcode 项目

**解决**：
1. 在 Xcode 左侧 **Project Navigator** 中检查是否有以下文件夹：
   - DesignTokens（3 个文件）
   - Components（5 个文件）
   - Views（6 个文件）
   - Models（4 个文件）
   - Mocks（1 个文件）
   - Navigation（1 个文件）

2. 如果文件夹缺失：
   - 右键点击 `ZhitiaoPrototype` 文件夹
   - 选择 **"Add Files to ZhitiaoPrototype..."**
   - 导航到：`/Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype/ZhitiaoPrototype`
   - 全选所有文件夹
   - 勾选 **"Create groups"**
   - 点击 **"Add"**

3. 重新编译（Cmd+B）

### 问题 3：应用启动后崩溃

**原因**：代码运行时错误

**解决**：
1. 查看 Xcode 控制台（Cmd+Shift+C）
2. 找到红色错误信息（通常在最后几行）
3. 截图或复制错误信息
4. 反馈给开发者

### 问题 4：看不到登录页，显示空白

**原因**：可能的原因包括：
- SwiftData 模板代码未完全替换
- ContentView.swift 加载错误

**解决**：
1. 查看 Xcode 控制台（Cmd+Shift+C）
2. 查找红色或黄色警告信息
3. 截图或复制错误信息
4. 反馈给开发者

---

## 📚 相关文档

- **快速开始**：`QUICK_START.md`（5 分钟快速运行流程）
- **完整验收**：`VERIFICATION_CHECKLIST.md`（39 个检查点，30 分钟）
- **工程说明**：`README.md`（详细的工程结构和技术实现）
- **清理脚本**：`clean_build.sh`（自动清理 Xcode 缓存）

---

## 🆘 紧急联系

如遇到无法解决的问题：

1. **记录错误信息**：
   - Xcode 控制台（Cmd+Shift+C）的完整输出
   - 编译错误信息（Issue Navigator 的截图）
   - Xcode 版本（Xcode → About Xcode）
   - macOS 版本（关于本机）

2. **提供环境信息**：
   ```bash
   # 查看 Xcode 版本
   xcodebuild -version
   
   # 查看 Swift 版本
   swift --version
   
   # 查看 macOS 版本
   sw_vers
   ```

3. **反馈问题**：
   - 包含所有错误信息和环境信息
   - 说明已尝试的故障排查步骤

---

**预计总时间**：5 分钟（基础验收）  
**当前版本**：v1.0.0  
**最后更新**：2025-10-12

**Good Luck! 🚀**

