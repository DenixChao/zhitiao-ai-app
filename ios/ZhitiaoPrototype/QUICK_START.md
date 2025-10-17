# 快速开始指南

**目标**：5 分钟内运行原型工程

---

## 步骤 1：打开工程（30 秒）

```bash
cd /Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype
open ZhitiaoPrototype.xcodeproj
```

**等待 Xcode 启动**（约 10 秒）

---

## 步骤 2：清理构建（30 秒）

在 Xcode 中：

1. 菜单栏 → **Product** → **Clean Build Folder**
2. 快捷键：**Shift+Cmd+K**
3. 等待清理完成（约 5 秒）

---

## 步骤 3：编译项目（1 分钟）

1. 菜单栏 → **Product** → **Build**
2. 快捷键：**Cmd+B**
3. 等待编译完成（首次约 20-30 秒）
4. **检查结果**：顶部应显示 **"Build Succeeded"**

**如果编译失败**：
- 查看错误信息（通常在左侧 Issue Navigator）
- 常见问题：文件未添加到项目（见下方"故障排查"）

---

## 步骤 4：运行应用（1 分钟）

1. **选择目标设备**：
   - Xcode 顶部 → 点击设备选择器
   - 选择 **"iPhone 15"**（或任意 iOS 16+ 模拟器）

2. **启动应用**：
   - 菜单栏 → **Product** → **Run**
   - 快捷键：**Cmd+R**
   - 等待启动（约 10-20 秒）

3. **验证启动成功**：
   - ✅ 模拟器自动打开
   - ✅ 看到登录页（邮箱输入框 + "发送验证码"按钮）

---

## 步骤 5：快速体验（2 分钟）

### 登录
1. 输入邮箱：`test@example.com`
2. 点击 **"发送验证码"**（等待 1 秒）
3. 输入验证码：`123456`
4. 点击 **"登录"**（等待 1 秒）
5. ✅ 进入名句列表页

### 浏览名句
1. 滑动浏览 20 条名句
2. 点击搜索框，输入 `天行健`
3. ✅ 列表自动过滤

### 生成文段
1. 点击任意名句卡片
2. 选择 "积极向上" → 点击 **"下一步"**
3. 选择 "第一人称" → 点击 **"下一步"**
4. 选择 "细腻描写" → 点击 **"生成文段"**（等待 2 秒）
5. ✅ 看到生成结果页（评分 82 分）

### 用户中心
1. 返回名句列表（左上角返回按钮）
2. 点击右上角头像图标
3. ✅ 看到用户中心（等级 Lv.5，经验 1250）

---

## 步骤 6：启用热加载（可选，5 分钟）

### 安装 InjectionIII

1. 打开 **Mac App Store**
2. 搜索 **"InjectionIII"**
3. 点击 **"获取"** 或 **"下载"**
4. 安装完成后，在 **Applications** 中找到并打开

### 配置 InjectionIII

1. 点击菜单栏 **InjectionIII 图标**
2. 选择 **"Open Project..."**
3. 导航到：
   ```
   /Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype
   ```
4. 点击 **"Open"**
5. ✅ InjectionIII 开始监听

### 测试热加载

1. 确保应用正在运行（Cmd+R）
2. 在 Xcode 中打开任意 `.swift` 文件
3. 修改任意文本（如改变按钮标题）
4. 保存（Cmd+S）
5. ✅ 模拟器 < 1s 自动刷新
6. ✅ Xcode 控制台输出："🔥 Hot reload triggered"

---

## 故障排查

### 问题 1：编译失败 - "Cannot find type 'Item'"

**原因**：Xcode 缓存问题

**解决**：
```bash
# 执行清理脚本
cd /Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype
./clean_build.sh

# 在 Xcode 中：
# 1. Product → Clean Build Folder (Shift+Cmd+K)
# 2. 重新编译 (Cmd+B)
```

### 问题 2：编译失败 - "Cannot find 'XXX' in scope"

**原因**：文件未添加到 Xcode 项目

**解决**：
1. 在 Xcode 左侧 **Project Navigator** 中检查文件是否存在
2. 如果不存在：
   - 右键点击 `ZhitiaoPrototype` 文件夹
   - 选择 **"Add Files to ZhitiaoPrototype..."**
   - 导航到项目目录：`/Users/caojunren/Desktop/纸条AI练笔/ios/ZhitiaoPrototype/ZhitiaoPrototype`
   - 全选所有文件夹（DesignTokens、Components、Views、Models、Mocks、Navigation）
   - 勾选 **"Create groups"**
   - 点击 **"Add"**
3. 重新编译（Cmd+B）

### 问题 3：应用启动后崩溃

**原因**：代码运行时错误

**解决**：
1. 查看 Xcode 控制台（Cmd+Shift+C）
2. 找到红色错误信息
3. 记录错误并反馈

### 问题 4：热加载不工作

**原因**：InjectionIII 未正确配置

**解决**：
1. 确认 InjectionIII.app 正在运行（菜单栏有图标）
2. 重新选择项目目录（Open Project）
3. 重启 InjectionIII.app
4. 重新运行项目（Cmd+R）

---

## 下一步

完成验收后：

1. **填写验收清单**：`VERIFICATION_CHECKLIST.md`
2. **记录验收结果**：标记通过/失败项
3. **反馈问题**：如有问题，记录详细错误信息
4. **开始迭代**：基于原型收集反馈，调整 UI 设计

---

## 紧急联系

如遇到无法解决的问题：

1. **查看文档**：`README.md`（详细说明）
2. **查看验收清单**：`VERIFICATION_CHECKLIST.md`（完整测试步骤）
3. **报告问题**：记录错误信息、截图、Xcode 版本

---

**预计总时间**：5-10 分钟（不含热加载配置）

**Good Luck! 🚀**

