# 性能基线记录

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：质量保障团队

---

## 文档说明

本文档记录纸条作文AI各版本的性能测试结果，用于：
- 建立性能基线（Baseline）
- 监控性能退化（Regression）
- 评估优化效果
- 发布前性能验收

---

## 测试环境

### 标准测试设备

| 项目 | 配置 | 备注 |
|------|------|------|
| 设备型号 | iPhone 12 | 中档设备，代表主流用户 |
| 系统版本 | iOS 15.0 | 最低支持版本 |
| 内存 | 4GB | - |
| 存储 | 128GB | 剩余空间 > 50GB |
| 网络环境 | WiFi (50Mbps) | 主测试环境 |
| 网络环境（备选） | 4G (10Mbps, 50ms latency) | 弱网测试 |
| 电池 | 100% 充电 | 能耗测试起始状态 |

### 后端环境

| 项目 | 配置 |
|------|------|
| 环境 | Staging |
| 服务器 | AWS EC2 t3.medium (2 vCPU, 4GB RAM) |
| 数据库 | PostgreSQL 14 (db.t3.micro) |
| Redis | Redis 7 (cache.t3.micro) |
| 地域 | us-east-1（或国内节点） |

### 测试工具

- **Xcode Instruments 14.0+**：
  - Time Profiler（CPU 分析）
  - Allocations（内存分析）
  - Network（网络分析）
  - Core Animation（帧率分析）
  - Energy Log（能耗分析）
- **Charles Proxy**：网络抓包与模拟
- **Postman**：API 性能测试
- **Stopwatch**：手动计时（用户感知时延）

---

## 性能目标（SLO）

### 响应时间

| 场景 | 目标 | 优秀 | 可接受 | 不可接受 |
|------|------|------|--------|----------|
| 冷启动 | < 3s | < 2s | 2-3s | > 3s |
| 热启动 | < 1s | < 0.5s | 0.5-1s | > 1s |
| 页面切换 | < 300ms | < 200ms | 200-300ms | > 300ms |
| 列表加载（首屏） | < 1s | < 0.5s | 0.5-1s | > 1s |
| 图片加载 | < 2s | < 1s | 1-2s | > 2s |
| AI 生成（p95） | < 5s | < 3s | 3-5s | > 5s |
| AI 生成（p99） | < 8s | < 5s | 5-8s | > 8s |
| 网络请求（p95） | < 1s | < 0.5s | 0.5-1s | > 1s |

### 用户体验

| 指标 | 目标 | 优秀 | 可接受 | 不可接受 |
|------|------|------|--------|----------|
| 列表滑动帧率 | 60fps | 60fps | 55-60fps | < 55fps |
| 动画流畅度 | 60fps | 60fps | 55-60fps | < 55fps |
| 交互响应延迟 | < 100ms | < 50ms | 50-100ms | > 100ms |
| 内存占用（运行时） | < 150MB | < 100MB | 100-150MB | > 150MB |
| 内存峰值 | < 200MB | < 150MB | 150-200MB | > 200MB |
| 1小时电池消耗 | < 10% | < 5% | 5-10% | > 10% |
| 应用大小（IPA） | < 50MB | < 30MB | 30-50MB | > 50MB |

### 可靠性

| 指标 | 目标 | 优秀 | 可接受 | 不可接受 |
|------|------|------|--------|----------|
| Crash-free 率 | > 99.5% | > 99.9% | 99.5-99.9% | < 99.5% |
| API 成功率 | > 99% | > 99.9% | 99-99.9% | < 99% |
| AI 生成成功率 | > 95% | > 98% | 95-98% | < 95% |

---

## 基线测试结果

### V1.0.0 基线（待测试）

**测试日期**：YYYY-MM-DD  
**测试人员**：[姓名]  
**测试轮次**：第 1 轮

#### 1. 启动性能

| 指标 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| 冷启动时间 | - | < 3s | - | 从点击图标到首屏可交互 |
| 热启动时间 | - | < 1s | - | 从后台恢复到首屏可交互 |
| 首屏数据加载 | - | < 1s | - | 首页推荐名句列表 |

**测试步骤**：
1. 删除应用并重新安装
2. 启动 Instruments Time Profiler
3. 点击应用图标，记录到首屏完全可交互的时间
4. 重复测试 5 次，取平均值

**结果记录**：
```
测试1: ___ ms
测试2: ___ ms
测试3: ___ ms
测试4: ___ ms
测试5: ___ ms
平均值: ___ ms
```

#### 2. 页面切换性能

| 页面切换 | 测试结果 | 目标 | 达标 | 备注 |
|----------|----------|------|------|------|
| 主页 → 名句列表 | - | < 300ms | - | - |
| 名句列表 → 名句详情 | - | < 300ms | - | - |
| 名句详情 → 选择流程 | - | < 300ms | - | - |
| 选择流程 → 生成结果 | - | < 300ms | - | - |
| 生成结果 → 练习页面 | - | < 300ms | - | - |

#### 3. AI 生成性能

**测试场景**：用户完成选择流程后点击生成

| 指标 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| p50（中位数） | - | - | - | 20 次测试中第 10 快 |
| p95 | - | < 5s | - | 20 次测试中第 19 快 |
| p99 | - | < 8s | - | 20 次测试中第 20 快 |
| 平均值 | - | - | - | 所有测试平均 |
| 最快 | - | - | - | - |
| 最慢 | - | - | - | - |

**测试步骤**：
1. 完成登录流程
2. 进入名句详情页
3. 完成 3 轮选择
4. 点击"生成"按钮，记录从点击到结果显示的时间
5. 重复测试 20 次
6. 按耗时从小到大排序，计算 p50/p95/p99

**结果记录**（单位：ms）：
```
1. ___ ms
2. ___ ms
3. ___ ms
...
20. ___ ms

排序后:
p50 (第10): ___ ms
p95 (第19): ___ ms
p99 (第20): ___ ms
```

**RAG 启用情况**：
- [ ] RAG 已启用
- [ ] RAG 未启用（直接生成）

#### 4. 列表滑动性能

**测试场景**：名句列表页快速上下滑动

| 指标 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| 平均帧率 | - | 60fps | - | - |
| 最低帧率 | - | > 55fps | - | - |
| 掉帧次数 | - | < 5 次/30s | - | 连续 2 帧低于 55fps 算 1 次掉帧 |
| 滑动响应延迟 | - | < 50ms | - | 触摸到列表开始移动 |

**测试步骤**：
1. 进入名句列表页（加载至少 50 条数据）
2. 启动 Instruments Core Animation
3. 快速上下滑动 30 秒
4. 记录帧率图表，统计掉帧次数

#### 5. 内存占用

| 场景 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| 启动后（空闲） | - | < 100MB | - | 首屏加载完成，无操作 |
| 浏览名句列表 | - | < 120MB | - | 滑动加载 50 条数据 |
| AI 生成中 | - | < 150MB | - | 生成过程中 |
| 查看生成结果 | - | < 150MB | - | 显示生成的文段 |
| 内存峰值 | - | < 200MB | - | 运行 10 分钟内的最高值 |

**测试步骤**：
1. 启动 Instruments Allocations
2. 完成启动→浏览→生成→查看结果的完整流程
3. 记录各阶段内存占用
4. 持续运行 10 分钟，记录峰值

#### 6. 网络请求性能

**测试场景**：WiFi 环境下的 API 调用

| 接口 | 测试结果（p95） | 目标 | 达标 | 备注 |
|------|-----------------|------|------|------|
| POST /auth/send-code-email | - | < 1s | - | 发送验证码 |
| POST /auth/login/email | - | < 1s | - | 登录 |
| GET /quotes?page=1&size=20 | - | < 1s | - | 获取名句列表 |
| GET /quotes/:id | - | < 500ms | - | 获取名句详情 |
| POST /ai/generate-paragraph | - | < 5s | - | AI 生成（含 RAG） |
| GET /user/profile | - | < 500ms | - | 获取用户信息 |

**测试步骤**：
1. 使用 Postman 或 Charles Proxy 记录网络请求
2. 每个接口测试 20 次
3. 计算 p95（第 19 快的时间）

#### 7. 电池消耗

**测试场景**：模拟正常使用 1 小时

| 指标 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| 1 小时电池消耗 | - | < 10% | - | 充满电后开始测试 |
| 平均功率 | - | - | - | 单位：mW |
| 峰值功率 | - | - | - | AI 生成时的功率 |

**测试步骤**：
1. 将设备充电至 100%
2. 拔掉电源，启动 Instruments Energy Log
3. 模拟正常使用：浏览 10 分钟 → 生成 3 次 → 练习 1 次 → 浏览 10 分钟（循环）
4. 持续 1 小时
5. 记录剩余电量与能耗数据

**使用模式**：
- 浏览名句列表：20% 时间
- 查看名句详情：15% 时间
- 完成选择流程：10% 时间
- AI 生成：5% 时间
- 查看生成结果：15% 时间
- 回忆练习：20% 时间
- 其他（用户中心/设置）：15% 时间

#### 8. 应用大小

| 指标 | 测试结果 | 目标 | 达标 | 备注 |
|------|----------|------|------|------|
| IPA 文件大小 | - | < 50MB | - | 构建产物 |
| 安装后大小 | - | < 100MB | - | 首次安装后 |
| 运行一周后大小 | - | < 200MB | - | 包含缓存数据 |

**测试步骤**：
1. 构建 Release 版本（Ad Hoc 或 App Store）
2. 导出 IPA 文件，查看文件大小
3. 安装到设备，查看"设置 → 通用 → iPhone 储存空间"中的应用大小
4. 正常使用一周后，再次查看应用大小

---

## 历史对比

### 版本对比表

| 指标 | v1.0.0 | v1.1.0 | v1.2.0 | 趋势 |
|------|--------|--------|--------|------|
| 冷启动时间 | - | - | - | - |
| AI 生成 p95 | - | - | - | - |
| 列表滑动帧率 | - | - | - | - |
| 内存峰值 | - | - | - | - |
| 应用大小 | - | - | - | - |

**趋势说明**：
- ⬆️ 性能提升
- ➡️ 持平
- ⬇️ 性能退化（需调查原因）

---

## 性能优化记录

### 优化项 1：[优化名称]

**版本**：v1.1.0  
**日期**：YYYY-MM-DD  
**负责人**：[姓名]

**问题描述**：
[描述性能问题，如"冷启动时间 4.2s，超过目标 3s"]

**优化方案**：
[描述优化措施，如"延迟加载非关键资源、优化图片加载"]

**优化效果**：

| 指标 | 优化前 | 优化后 | 提升 |
|------|--------|--------|------|
| 冷启动时间 | 4.2s | 2.8s | 33% ⬆️ |

**相关 PR**：[#123](https://github.com/org/repo/pull/123)

---

### 优化项 2：[优化名称]

**版本**：v1.2.0  
**日期**：YYYY-MM-DD  
**负责人**：[姓名]

**问题描述**：
[...]

**优化方案**：
[...]

**优化效果**：

| 指标 | 优化前 | 优化后 | 提升 |
|------|--------|--------|------|
| [...] | [...] | [...] | [...] |

**相关 PR**：[#456](https://github.com/org/repo/pull/456)

---

## 测试脚本

### 1. 冷启动自动化测试（Xcode UI Test）

```swift
func testColdLaunchPerformance() {
    measure(metrics: [XCTApplicationLaunchMetric()]) {
        XCUIApplication().launch()
    }
}
```

### 2. AI 生成性能测试（Python 脚本）

```python
import requests
import time
import statistics

API_BASE = "https://staging-api.zhitiao.com"
TOKEN = "your-test-token"

results = []

for i in range(20):
    start = time.time()
    response = requests.post(
        f"{API_BASE}/api/ai/generate-paragraph",
        headers={"Authorization": f"Bearer {TOKEN}"},
        json={
            "quoteId": "test-quote-id",
            "selections": [...],
            "grade": "junior"
        }
    )
    end = time.time()
    
    if response.status_code == 200:
        duration_ms = (end - start) * 1000
        results.append(duration_ms)
        print(f"Test {i+1}: {duration_ms:.0f} ms")
    else:
        print(f"Test {i+1}: Failed - {response.status_code}")

# 计算统计数据
results.sort()
p50 = results[9]   # 第 10 个值（中位数）
p95 = results[18]  # 第 19 个值
p99 = results[19]  # 第 20 个值
avg = statistics.mean(results)

print(f"\n--- Results ---")
print(f"p50: {p50:.0f} ms")
print(f"p95: {p95:.0f} ms")
print(f"p99: {p99:.0f} ms")
print(f"Avg: {avg:.0f} ms")
print(f"Min: {min(results):.0f} ms")
print(f"Max: {max(results):.0f} ms")
```

### 3. 列表滑动性能测试（Xcode UI Test）

```swift
func testListScrollingPerformance() {
    let app = XCUIApplication()
    app.launch()
    
    // 导航到名句列表页
    app.buttons["名句库"].tap()
    
    let listView = app.tables["quoteList"]
    XCTAssertTrue(listView.waitForExistence(timeout: 5))
    
    // 测量滑动性能
    measure(metrics: [XCTOSSignpostMetric.scrollDecelerationMetric]) {
        listView.swipeUp(velocity: .fast)
        listView.swipeDown(velocity: .fast)
    }
}
```

---

## 性能监控告警规则

### 告警阈值

| 指标 | 警告阈值 | 严重阈值 | 通知渠道 |
|------|----------|----------|----------|
| 冷启动时间 | > 3s | > 4s | Slack + Email |
| AI 生成 p95 | > 5s | > 8s | Slack + Email |
| Crash-free 率 | < 99.5% | < 99% | Slack + PagerDuty |
| API 成功率 | < 99% | < 95% | Slack + PagerDuty |
| 内存峰值 | > 200MB | > 250MB | Slack |

### 监控工具

- **Firebase Performance Monitoring**：实时性能监控
- **Crashlytics**：崩溃监控
- **Sentry**：错误监控
- **Datadog / New Relic**：APM（可选）

---

## 变更历史

### 2025-10-11 - 初始版本

- 创建性能基线文档
- 定义测试环境与性能目标（SLO）
- 定义 8 大测试场景（启动/页面切换/AI 生成/滑动/内存/网络/电池/应用大小）
- 提供测试步骤与脚本模板
- 定义优化记录格式
- 定义告警规则

---

## 参考资源

- [Apple Performance Optimization](https://developer.apple.com/videos/play/wwdc2021/10087/)
- [Xcode Instruments User Guide](https://help.apple.com/instruments/)
- [Firebase Performance Monitoring](https://firebase.google.com/docs/perf-mon/get-started-ios)
- [Google Web Vitals](https://web.dev/vitals/)（可参考的性能指标体系）

