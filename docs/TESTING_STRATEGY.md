# 测试策略文档

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：质量保障团队

---

## 文档说明

本文档定义纸条作文AI项目的测试策略，包括测试分层、覆盖率目标、工具选型、测试时机和 CI/CD 集成。

---

## 测试金字塔

```
              /\
             /UI\           10% - UI 测试（关键路径冒烟测试）
            /────\
           /集成测\         20% - 集成测试（API/数据库/服务间）
          /────────\
         /  单元测  \       70% - 单元测试（业务逻辑/工具函数）
        /____________\
```

### 分层原则

1. **单元测试（70%）**：
   - 快速、独立、可重复
   - 测试最小单元（函数/方法/类）
   - Mock 外部依赖
   - 覆盖边界条件

2. **集成测试（20%）**：
   - 测试模块间协作
   - 验证数据流与状态转换
   - 使用真实或 Test Double
   - 关注接口契约

3. **UI 测试（10%）**：
   - 仅覆盖主路径
   - 验证用户关键流程
   - 成本高、速度慢
   - 避免过度依赖

---

## iOS 前端测试

### 1. 单元测试（XCTest）

**测试对象**：
- Services（网络请求/本地存储/业务逻辑）
- ViewModels（状态迁移/数据绑定/错误处理）
- Utils（工具函数/验证器/格式化器）
- Models（数据转换/验证逻辑）

**覆盖率目标**：≥ 70%

**示例**：
```swift
import XCTest
@testable import ZhitiaoLite

final class AuthServiceTests: XCTestCase {
    var sut: AuthService!
    var mockAPIClient: MockAPIClient!
    
    override func setUp() {
        super.setUp()
        mockAPIClient = MockAPIClient()
        sut = AuthService(apiClient: mockAPIClient)
    }
    
    override func tearDown() {
        sut = nil
        mockAPIClient = nil
        super.tearDown()
    }
    
    // MARK: - 成功路径
    
    func testSendVerificationCode_Success() async throws {
        // Given
        let email = "test@example.com"
        mockAPIClient.mockResponse = SendCodeResponse(success: true, cooldownSeconds: 60)
        
        // When
        let result = try await sut.sendVerificationCode(email: email)
        
        // Then
        XCTAssertTrue(result.success)
        XCTAssertEqual(result.cooldownSeconds, 60)
        XCTAssertEqual(mockAPIClient.lastRequest?.email, email)
    }
    
    func testLogin_Success() async throws {
        // Given
        let email = "test@example.com"
        let code = "123456"
        mockAPIClient.mockResponse = LoginResponse(
            token: "mock-token",
            refreshToken: "mock-refresh-token",
            user: User(id: UUID(), email: email, grade: .junior)
        )
        
        // When
        let result = try await sut.login(email: email, code: code)
        
        // Then
        XCTAssertEqual(result.user.email, email)
        XCTAssertNotNil(result.token)
    }
    
    // MARK: - 失败路径
    
    func testSendVerificationCode_InvalidEmail() async {
        // Given
        let invalidEmail = "invalid-email"
        
        // When & Then
        do {
            _ = try await sut.sendVerificationCode(email: invalidEmail)
            XCTFail("应该抛出错误")
        } catch let error as ValidationError {
            XCTAssertEqual(error, .invalidEmail)
        } catch {
            XCTFail("错误类型不匹配")
        }
    }
    
    func testLogin_NetworkTimeout() async {
        // Given
        mockAPIClient.mockError = NetworkError.timeout
        
        // When & Then
        do {
            _ = try await sut.login(email: "test@example.com", code: "123456")
            XCTFail("应该抛出超时错误")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .timeout)
        } catch {
            XCTFail("错误类型不匹配")
        }
    }
    
    // MARK: - 边界条件
    
    func testSendVerificationCode_Cooldown() async throws {
        // Given
        let email = "test@example.com"
        mockAPIClient.mockError = APIError.cooldownActive(remainingSeconds: 45)
        
        // When & Then
        do {
            _ = try await sut.sendVerificationCode(email: email)
            XCTFail("应该抛出冷却错误")
        } catch let error as APIError {
            if case .cooldownActive(let seconds) = error {
                XCTAssertEqual(seconds, 45)
            } else {
                XCTFail("错误类型不匹配")
            }
        } catch {
            XCTFail("错误类型不匹配")
        }
    }
}
```

**ViewModel 测试示例**：
```swift
final class AuthPhoneViewModelTests: XCTestCase {
    var sut: AuthPhoneViewModel!
    var mockAuthService: MockAuthService!
    
    override func setUp() {
        super.setUp()
        mockAuthService = MockAuthService()
        sut = AuthPhoneViewModel(authService: mockAuthService)
    }
    
    // MARK: - 状态迁移
    
    func testSendCode_StateTransition() async {
        // Given
        sut.email = "test@example.com"
        mockAuthService.mockSendCodeResult = .success(SendCodeResponse(success: true, cooldownSeconds: 60))
        
        // When
        XCTAssertEqual(sut.state, .idle)
        await sut.sendCode()
        
        // Then
        XCTAssertEqual(sut.state, .codeSent)
        XCTAssertEqual(sut.cooldownSeconds, 60)
    }
    
    func testSendCode_FailureState() async {
        // Given
        sut.email = "test@example.com"
        mockAuthService.mockSendCodeResult = .failure(NetworkError.timeout)
        
        // When
        await sut.sendCode()
        
        // Then
        XCTAssertEqual(sut.state, .error)
        XCTAssertNotNil(sut.errorMessage)
    }
    
    // MARK: - 数据绑定
    
    func testEmailValidation() {
        // Given & When
        sut.email = "invalid-email"
        
        // Then
        XCTAssertFalse(sut.isEmailValid)
        XCTAssertFalse(sut.canSendCode)
    }
    
    func testCanSendCode_AllConditions() {
        // Given
        sut.email = "test@example.com"
        sut.cooldownSeconds = 0
        sut.hasAgreedToPrivacy = true
        
        // When & Then
        XCTAssertTrue(sut.canSendCode)
    }
}
```

**运行命令**：
```bash
xcodebuild test -scheme ZhitiaoLite -destination 'platform=iOS Simulator,name=iPhone 14'

# 或使用 Xcode GUI：Cmd+U
```

---

### 2. 快照测试（swift-snapshot-testing）

**测试对象**：
- 可复用组件（Button/TextField/Modal/Toast）
- 关键页面的状态变体（加载/成功/失败/空态）
- Light/Dark 模式对比

**工具**：[PointFree/swift-snapshot-testing](https://github.com/pointfreeco/swift-snapshot-testing)

**安装**：
```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/pointfreeco/swift-snapshot-testing", from: "1.10.0")
]
```

**示例**：
```swift
import XCTest
import SnapshotTesting
@testable import ZhitiaoLite

final class PrimaryButtonSnapshotTests: XCTestCase {
    
    func testPrimaryButton_Default() {
        let button = PrimaryButton(title: "登录", action: {})
        assertSnapshot(matching: button, as: .image(layout: .sizeThatFits))
    }
    
    func testPrimaryButton_Disabled() {
        let button = PrimaryButton(title: "登录", action: {}, isDisabled: true)
        assertSnapshot(matching: button, as: .image(layout: .sizeThatFits))
    }
    
    func testPrimaryButton_Loading() {
        let button = PrimaryButton(title: "登录", action: {}, isLoading: true)
        assertSnapshot(matching: button, as: .image(layout: .sizeThatFits))
    }
    
    func testPrimaryButton_DarkMode() {
        let button = PrimaryButton(title: "登录", action: {})
        assertSnapshot(matching: button, as: .image(layout: .sizeThatFits, traits: .init(userInterfaceStyle: .dark)))
    }
    
    func testPrimaryButton_WithIcon() {
        let button = PrimaryButton(title: "登录", action: {}, leadingIcon: "envelope")
        assertSnapshot(matching: button, as: .image(layout: .sizeThatFits))
    }
}
```

**更新快照**：
```bash
# 环境变量控制是否记录新快照
SNAPSHOT_RECORDING=1 xcodebuild test -scheme ZhitiaoLite
```

**最佳实践**：
- 每个组件覆盖所有变体（Default/Disabled/Loading/Error）
- 覆盖 Light/Dark 模式
- 覆盖不同设备尺寸（iPhone SE / iPhone 14 Pro / iPad）
- 快照文件提交到 Git，方便 Code Review

---

### 3. UI 测试（XCUITest）

**测试对象**：
- 冒烟测试：登录→浏览名句→选择→生成→查看结果
- 仅覆盖主路径，不测试边界情况

**示例**：
```swift
import XCTest

final class AuthFlowUITests: XCTestCase {
    var app: XCUIApplication!
    
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["--uitesting"]
        app.launch()
    }
    
    func testLoginFlow_HappyPath() {
        // 1. 隐私协议
        let agreeButton = app.buttons["同意并继续"]
        XCTAssertTrue(agreeButton.waitForExistence(timeout: 2))
        agreeButton.tap()
        
        // 2. 邮箱登录
        let emailField = app.textFields["邮箱地址"]
        XCTAssertTrue(emailField.exists)
        emailField.tap()
        emailField.typeText("test@example.com")
        
        let sendCodeButton = app.buttons["发送验证码"]
        sendCodeButton.tap()
        
        // 3. 验证码输入
        let codeInput = app.otherElements["验证码输入"]
        XCTAssertTrue(codeInput.waitForExistence(timeout: 2))
        // 模拟自动填充
        app.typeText("123456")
        
        // 4. 年级选择
        let gradeButton = app.buttons["初中"]
        XCTAssertTrue(gradeButton.waitForExistence(timeout: 2))
        gradeButton.tap()
        
        let confirmButton = app.buttons["确认"]
        confirmButton.tap()
        
        // 5. 验证进入主页
        let mainTitle = app.staticTexts["推荐名句"]
        XCTAssertTrue(mainTitle.waitForExistence(timeout: 2))
    }
    
    func testLoginFlow_InvalidEmail() {
        // 1. 跳过隐私协议
        app.buttons["同意并继续"].tap()
        
        // 2. 输入无效邮箱
        let emailField = app.textFields["邮箱地址"]
        emailField.tap()
        emailField.typeText("invalid-email")
        
        let sendCodeButton = app.buttons["发送验证码"]
        XCTAssertFalse(sendCodeButton.isEnabled)
        
        // 3. 验证错误提示
        let errorLabel = app.staticTexts["请输入正确的邮箱地址"]
        XCTAssertTrue(errorLabel.exists)
    }
}
```

**运行命令**：
```bash
xcodebuild test -scheme ZhitiaoLiteUITests -destination 'platform=iOS Simulator,name=iPhone 14'
```

**最佳实践**：
- 使用 Page Object 模式封装页面元素
- 设置 accessibility identifier 方便定位元素
- 使用 `waitForExistence(timeout:)` 处理异步加载
- 避免 `sleep()`，使用条件等待
- 使用 `launchArguments` 控制测试环境（如跳过网络请求、使用 Mock 数据）

---

## 后端测试

### 1. 单元测试（Jest）

**测试对象**：
- Services/Utils 的纯函数逻辑
- 业务规则验证
- 数据转换/格式化

**覆盖率目标**：≥ 80%

**示例**：
```javascript
// services/authService.test.ts
import { AuthService } from './authService';
import { UserRepository } from '../repositories/userRepository';
import { RedisClient } from '../utils/redis';
import { EmailService } from './emailService';

describe('AuthService', () => {
  let authService: AuthService;
  let mockUserRepo: jest.Mocked<UserRepository>;
  let mockRedis: jest.Mocked<RedisClient>;
  let mockEmailService: jest.Mocked<EmailService>;

  beforeEach(() => {
    mockUserRepo = {
      findByEmail: jest.fn(),
      create: jest.fn(),
      update: jest.fn(),
    } as any;

    mockRedis = {
      get: jest.fn(),
      set: jest.fn(),
      del: jest.fn(),
    } as any;

    mockEmailService = {
      sendVerificationCode: jest.fn(),
    } as any;

    authService = new AuthService(mockUserRepo, mockRedis, mockEmailService);
  });

  describe('sendVerificationCode', () => {
    it('应该成功发送验证码', async () => {
      // Given
      const email = 'test@example.com';
      mockRedis.get.mockResolvedValue(null); // 无冷却
      mockEmailService.sendVerificationCode.mockResolvedValue(true);

      // When
      const result = await authService.sendVerificationCode(email);

      // Then
      expect(result.success).toBe(true);
      expect(result.cooldownSeconds).toBe(60);
      expect(mockRedis.set).toHaveBeenCalledWith(
        expect.stringContaining(email),
        expect.any(String),
        'EX',
        300 // 5 分钟过期
      );
      expect(mockEmailService.sendVerificationCode).toHaveBeenCalledWith(
        email,
        expect.stringMatching(/^\d{6}$/) // 6 位数字
      );
    });

    it('应该拒绝冷却期内的重复请求', async () => {
      // Given
      const email = 'test@example.com';
      mockRedis.get.mockResolvedValue('123456'); // 存在验证码

      // When & Then
      await expect(authService.sendVerificationCode(email)).rejects.toThrow(
        'COOLDOWN_ACTIVE'
      );
      expect(mockEmailService.sendVerificationCode).not.toHaveBeenCalled();
    });

    it('应该验证邮箱格式', async () => {
      // Given
      const invalidEmail = 'invalid-email';

      // When & Then
      await expect(authService.sendVerificationCode(invalidEmail)).rejects.toThrow(
        'INVALID_EMAIL'
      );
    });
  });

  describe('verifyCode', () => {
    it('应该成功验证正确的验证码', async () => {
      // Given
      const email = 'test@example.com';
      const code = '123456';
      mockRedis.get.mockResolvedValue(code);

      // When
      const result = await authService.verifyCode(email, code);

      // Then
      expect(result).toBe(true);
      expect(mockRedis.del).toHaveBeenCalledWith(expect.stringContaining(email));
    });

    it('应该拒绝错误的验证码', async () => {
      // Given
      const email = 'test@example.com';
      const code = '123456';
      mockRedis.get.mockResolvedValue('654321'); // 不匹配

      // When
      const result = await authService.verifyCode(email, code);

      // Then
      expect(result).toBe(false);
      expect(mockRedis.del).not.toHaveBeenCalled();
    });

    it('应该拒绝过期的验证码', async () => {
      // Given
      const email = 'test@example.com';
      const code = '123456';
      mockRedis.get.mockResolvedValue(null); // 已过期

      // When
      const result = await authService.verifyCode(email, code);

      // Then
      expect(result).toBe(false);
    });
  });
});
```

**运行命令**：
```bash
npm test

# 查看覆盖率
npm run test:coverage
```

---

### 2. 集成测试（Jest + Supertest）

**测试对象**：
- 所有 API 端点的成功/失败路径
- 数据库操作验证
- 认证/授权中间件

**示例**：
```javascript
// routes/auth.integration.test.ts
import request from 'supertest';
import { app } from '../app';
import { prisma } from '../utils/prisma';
import { redisClient } from '../utils/redis';

describe('POST /api/auth/send-code-email', () => {
  beforeAll(async () => {
    await prisma.$connect();
  });

  afterAll(async () => {
    await prisma.$disconnect();
    await redisClient.quit();
  });

  beforeEach(async () => {
    // 清理测试数据
    await prisma.user.deleteMany({ where: { email: { contains: '@test.com' } } });
    await redisClient.flushdb();
  });

  it('应该成功发送验证码', async () => {
    // Given
    const email = 'test@test.com';

    // When
    const response = await request(app)
      .post('/api/auth/send-code-email')
      .send({ email })
      .expect(200);

    // Then
    expect(response.body.success).toBe(true);
    expect(response.body.cooldownSeconds).toBe(60);

    // 验证 Redis 存储
    const cachedCode = await redisClient.get(`verification_code:${email}`);
    expect(cachedCode).toMatch(/^\d{6}$/);
  });

  it('应该拒绝无效邮箱', async () => {
    // Given
    const invalidEmail = 'invalid-email';

    // When
    const response = await request(app)
      .post('/api/auth/send-code-email')
      .send({ email: invalidEmail })
      .expect(400);

    // Then
    expect(response.body.error).toBe('INVALID_EMAIL');
  });

  it('应该执行频率限制', async () => {
    // Given
    const email = 'test@test.com';
    await request(app).post('/api/auth/send-code-email').send({ email });

    // When - 立即再次请求
    const response = await request(app)
      .post('/api/auth/send-code-email')
      .send({ email })
      .expect(429);

    // Then
    expect(response.body.error).toBe('COOLDOWN_ACTIVE');
    expect(response.body.remainingSeconds).toBeGreaterThan(0);
  });
});

describe('POST /api/auth/login/email', () => {
  it('应该成功登录并返回 token', async () => {
    // Given
    const email = 'test@test.com';
    const code = '123456';
    await redisClient.set(`verification_code:${email}`, code, 'EX', 300);

    // When
    const response = await request(app)
      .post('/api/auth/login/email')
      .send({ email, code })
      .expect(200);

    // Then
    expect(response.body.token).toBeDefined();
    expect(response.body.refreshToken).toBeDefined();
    expect(response.body.user).toMatchObject({
      email,
      emailVerified: true,
    });

    // 验证数据库写入
    const user = await prisma.user.findUnique({ where: { email } });
    expect(user).not.toBeNull();
  });

  it('应该拒绝错误的验证码', async () => {
    // Given
    const email = 'test@test.com';
    const code = '123456';
    await redisClient.set(`verification_code:${email}`, '654321', 'EX', 300);

    // When
    const response = await request(app)
      .post('/api/auth/login/email')
      .send({ email, code })
      .expect(401);

    // Then
    expect(response.body.error).toBe('INVALID_CODE');
  });
});
```

**运行命令**：
```bash
npm run test:integration
```

---

### 3. 契约测试（Contract Testing）

**目的**：确保 API 实际响应与 OpenAPI 规范一致

**工具**：手动验证 或 [Pact](https://pact.io/)

**示例**（手动验证）：
```javascript
// tests/contract/auth.contract.test.ts
import request from 'supertest';
import { app } from '../../app';
import OpenAPIValidator from 'express-openapi-validator';

describe('Auth API Contract', () => {
  it('POST /api/auth/send-code-email 响应符合 OpenAPI 规范', async () => {
    // Given
    const email = 'test@test.com';

    // When
    const response = await request(app)
      .post('/api/auth/send-code-email')
      .send({ email });

    // Then
    expect(response.status).toBe(200);
    expect(response.body).toMatchObject({
      success: expect.any(Boolean),
      cooldownSeconds: expect.any(Number),
    });
  });
});
```

**自动化验证**（使用 express-openapi-validator）：
```javascript
// app.ts
import * as OpenApiValidator from 'express-openapi-validator';

app.use(
  OpenApiValidator.middleware({
    apiSpec: './openapi.yaml',
    validateRequests: true,
    validateResponses: true, // 启用响应验证
  })
);
```

---

## 性能基线测试

### 测试环境

- **设备**：iPhone 12（中档设备）
- **系统**：iOS 15.0+
- **网络**：WiFi（50Mbps）或模拟 4G
- **后端**：Staging 环境
- **工具**：Xcode Instruments（Time Profiler、Network、Energy Log）

### 测试场景与指标

| 场景 | 指标 | 目标 | 测量方法 |
|------|------|------|----------|
| 冷启动 | 从点击图标到首屏可交互 | < 3s | Time Profiler |
| 登录流程 | 输入邮箱→验证码→年级选择→进入主页 | < 5s | 手动计时 + Network |
| AI 生成 | 点击生成→返回结果 | p95 < 5s, p99 < 8s | Network + 服务端日志 |
| 列表滑动 | 滑动帧率 | 60fps（无卡顿） | Core Animation Instrument |
| 内存占用 | 应用运行时内存 | < 150MB | Memory Graph |
| 电池消耗 | 1 小时使用电池消耗 | < 10% | Energy Log |

### 测试步骤

1. **冷启动测试**：
   ```bash
   # 1. 删除应用
   # 2. 重新安装
   # 3. 启动 Instruments Time Profiler
   # 4. 点击应用图标
   # 5. 记录到首屏可交互的时间
   ```

2. **AI 生成测试**（p95/p99）：
   ```bash
   # 1. 完成登录
   # 2. 进入生成页面
   # 3. 连续生成 20 次，记录每次耗时
   # 4. 计算 p95（20次中第19快的时间）和 p99（第20快的时间）
   ```

3. **列表滑动测试**：
   ```bash
   # 1. 启动 Instruments Core Animation
   # 2. 进入名句列表页
   # 3. 快速上下滑动 30 秒
   # 4. 查看帧率图表，统计掉帧次数
   ```

### 基线记录

所有性能测试结果记录在 [PERFORMANCE_BASELINE.md](./PERFORMANCE_BASELINE.md)。

---

## 测试时机与流程

### 开发流程中的测试节点

```
开发 → 单元测试 → 代码审查 → 集成测试 → UI 测试 → 性能测试 → 发布
  ↓        ↓           ↓            ↓           ↓          ↓           ↓
 TDD    自动化      人工审查     自动化      手动冒烟   手动测试    灰度发布
```

### 测试时机规则

1. **单元测试**：
   - 时机：开发完成后立即编写（推荐 TDD）
   - 频率：每次代码变更
   - 执行方式：本地 + CI

2. **快照测试**：
   - 时机：组件/页面完成后立即生成
   - 频率：UI 变更时更新快照
   - 执行方式：本地 + CI（快照失败会阻塞 PR）

3. **集成测试**：
   - 时机：后端接口实现后编写
   - 频率：API 变更时更新
   - 执行方式：CI

4. **UI 测试**：
   - 时机：功能联调通过后编写
   - 频率：主路径变更时更新
   - 执行方式：CI（发布前）

5. **性能测试**：
   - 时机：每个版本发布前
   - 频率：每个 Sprint 结束时
   - 执行方式：手动测试 + 基线对比

### V1-TASK014 QA 基线职责

在所有 V1 功能任务完成后，TASK014 负责：

1. **整合测试**：
   - 收集所有单元测试/集成测试/UI 测试
   - 补充遗漏的测试用例
   - 确保关键路径覆盖率 ≥ 60%

2. **回归测试**：
   - 执行完整测试套件
   - 验证所有功能正常工作
   - 检查无新增 Bug

3. **性能测试**：
   - 执行性能基线测试
   - 记录所有指标
   - 与目标对比，识别瓶颈

4. **输出报告**：
   - 测试覆盖率报告
   - 性能测试报告
   - Bug 清单与优先级

---

## CI/CD 集成

### GitHub Actions 配置

**文件**：`.github/workflows/ios-ci.yml`

```yaml
name: iOS CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  test:
    runs-on: macos-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: Setup Xcode
        uses: maxim-lobanov/setup-xcode@v1
        with:
          xcode-version: '14.0'

      - name: Install Dependencies
        run: |
          cd ios
          bundle install
          bundle exec pod install

      - name: Run Unit Tests
        run: |
          xcodebuild test \
            -workspace ios/ZhitiaoLite.xcworkspace \
            -scheme ZhitiaoLite \
            -destination 'platform=iOS Simulator,name=iPhone 14' \
            -resultBundlePath TestResults.xcresult \
            -enableCodeCoverage YES

      - name: Generate Coverage Report
        run: |
          xcrun xccov view --report --json TestResults.xcresult > coverage.json
          xcrun xccov view --report TestResults.xcresult

      - name: Upload Coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage.json
          fail_ci_if_error: true

      - name: Run Snapshot Tests
        run: |
          xcodebuild test \
            -workspace ios/ZhitiaoLite.xcworkspace \
            -scheme ZhitiaoLiteSnapshotTests \
            -destination 'platform=iOS Simulator,name=iPhone 14'

      - name: Upload Test Results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: test-results
          path: TestResults.xcresult

  lint:
    runs-on: macos-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: SwiftLint
        run: |
          brew install swiftlint
          swiftlint lint --reporter github-actions-logging
```

**文件**：`.github/workflows/backend-ci.yml`

```yaml
name: Backend CI

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  test:
    runs-on: ubuntu-latest

    services:
      postgres:
        image: postgres:14
        env:
          POSTGRES_USER: test
          POSTGRES_PASSWORD: test
          POSTGRES_DB: zhitiao_test
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

      redis:
        image: redis:7
        options: >-
          --health-cmd "redis-cli ping"
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 6379:6379

    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'
          cache-dependency-path: backend/package-lock.json

      - name: Install Dependencies
        run: |
          cd backend
          npm ci

      - name: Run Prisma Migrations
        run: |
          cd backend
          npx prisma migrate deploy
        env:
          DATABASE_URL: postgresql://test:test@localhost:5432/zhitiao_test

      - name: Run Unit Tests
        run: |
          cd backend
          npm run test:unit -- --coverage

      - name: Run Integration Tests
        run: |
          cd backend
          npm run test:integration
        env:
          DATABASE_URL: postgresql://test:test@localhost:5432/zhitiao_test
          REDIS_URL: redis://localhost:6379

      - name: Upload Coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: ./backend/coverage/coverage-final.json
          fail_ci_if_error: true

      - name: Lint
        run: |
          cd backend
          npm run lint
```

### 分支策略与测试要求

| 分支 | 测试要求 | 覆盖率要求 | 性能测试 |
|------|----------|------------|----------|
| Feature Branch | 单元测试通过 | 新增代码 ≥ 70% | 否 |
| Develop | 单元+集成测试通过 | 整体 ≥ 60% | 否 |
| Main | 单元+集成+UI 测试通过 | 整体 ≥ 60% | 是（发布前） |

---

## 工具与资源

### iOS 测试工具

- **XCTest**：Apple 官方测试框架
- **swift-snapshot-testing**：快照测试库
- **XCUITest**：Apple 官方 UI 测试框架
- **Instruments**：性能分析工具
- **SwiftLint**：代码风格检查

### 后端测试工具

- **Jest**：JavaScript 测试框架
- **Supertest**：HTTP 断言库
- **Prisma**：数据库 ORM（内置测试支持）
- **express-openapi-validator**：OpenAPI 契约验证

### CI/CD 工具

- **GitHub Actions**：持续集成
- **Codecov**：代码覆盖率报告
- **TestFlight**：iOS 测试分发

### 其他工具

- **Postman**：API 测试与文档
- **Charles Proxy**：网络抓包与调试
- **Sentry/Crashlytics**：错误监控

---

## 变更历史

### 2025-10-11 - 初始版本

- 创建测试策略文档
- 定义测试金字塔（70% 单元 / 20% 集成 / 10% UI）
- 定义 iOS 测试规范（XCTest / 快照测试 / XCUITest）
- 定义后端测试规范（Jest / Supertest / 契约测试）
- 定义性能基线测试流程
- 定义测试时机与 CI/CD 集成
- 提供完整代码示例

---

## 参考资源

- [XCTest Documentation](https://developer.apple.com/documentation/xctest)
- [swift-snapshot-testing](https://github.com/pointfreeco/swift-snapshot-testing)
- [Jest Documentation](https://jestjs.io/docs/getting-started)
- [Supertest Documentation](https://github.com/visionmedia/supertest)
- [Martin Fowler - Test Pyramid](https://martinfowler.com/articles/practical-test-pyramid.html)

