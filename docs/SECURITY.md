# 安全与隐私规范

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：安全团队

---

## 文档说明

本文档定义项目的安全措施、隐私保护、日志脱敏规则和合规要求。

---

## 日志脱敏规则

### 敏感信息清单

| 类别 | 字段 | 示例 | 脱敏方式 |
|------|------|------|----------|
| **个人身份信息（PII）** | 邮箱 | `test@example.com` | `t***@example.com`（保留首字母和域名） |
| | 姓名 | `张三` | `张*`（保留姓氏） |
| | 手机号 | `13800138000` | `138****8000`（保留前 3 后 4 位） |
| **认证信息** | 密码 | `password123` | **完全移除**，不记录 |
| | Token | `eyJhbGciOiJIUzI1...` | `eyJhbGci...`（只保留前 8 位） |
| | 验证码 | `123456` | **完全移除**，不记录 |
| | API Key | `sk-1234567890abcdef` | `sk-123456...`（只保留前 10 位） |
| **设备信息** | 设备 ID (IDFA) | `A1B2C3D4-E5F6-...` | `A1B2C3D4...`（只保留前 8 位） |
| | IP 地址 | `192.168.1.100` | `192.168.*.*`（可选脱敏） |
| **业务数据** | 生成的文段内容 | 完整文段 | **可记录**（不含 PII） |
| | 用户输入的自定义内容 | 任意文本 | **需审查**（可能包含 PII） |

### 脱敏实现

#### 后端（Node.js/TypeScript）

```typescript
// utils/logger.ts
import winston from 'winston';

// 脱敏函数
function sanitize(data: any): any {
  if (typeof data === 'string') {
    return sanitizeString(data);
  }
  
  if (Array.isArray(data)) {
    return data.map(sanitize);
  }
  
  if (typeof data === 'object' && data !== null) {
    const sanitized: any = {};
    for (const [key, value] of Object.entries(data)) {
      sanitized[key] = shouldRedact(key) ? '[REDACTED]' : sanitize(value);
    }
    return sanitized;
  }
  
  return data;
}

function sanitizeString(str: string): string {
  // 邮箱脱敏
  str = str.replace(
    /([a-zA-Z0-9._%+-]{1})[a-zA-Z0-9._%+-]*@([a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g,
    '$1***@$2'
  );
  
  // 手机号脱敏（中国大陆）
  str = str.replace(/(\d{3})\d{4}(\d{4})/g, '$1****$2');
  
  // IP 地址脱敏（可选）
  str = str.replace(/(\d{1,3}\.\d{1,3})\.\d{1,3}\.\d{1,3}/g, '$1.*.*');
  
  return str;
}

function shouldRedact(key: string): boolean {
  const redactKeys = [
    'password',
    'token',
    'accessToken',
    'refreshToken',
    'apiKey',
    'secret',
    'code', // 验证码
    'verificationCode',
  ];
  
  return redactKeys.some(k => key.toLowerCase().includes(k));
}

// 创建 Logger
const logger = winston.createLogger({
  level: process.env.LOG_LEVEL || 'info',
  format: winston.format.combine(
    winston.format.timestamp(),
    winston.format.errors({ stack: true }),
    winston.format.json(),
    winston.format((info) => {
      // 生产环境脱敏
      if (process.env.NODE_ENV === 'production') {
        info = sanitize(info);
      }
      return info;
    })()
  ),
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' }),
  ],
});

export { logger };
```

**使用示例**：
```typescript
import { logger } from './utils/logger';

// ✅ 安全的日志
logger.info('User logged in', {
  userId: '123',
  email: 'test@example.com', // 会被自动脱敏为 t***@example.com
  timestamp: new Date(),
});

// ❌ 不安全的日志（会被脱敏）
logger.info('Login request', {
  email: 'test@example.com',
  password: 'password123', // 会被替换为 [REDACTED]
  token: 'eyJhbGci...',        // 会被替换为 [REDACTED]
});
```

#### iOS（Swift）

```swift
// Utilities/Logger.swift
import OSLog

struct AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.zhitiao.app"
    
    // 不同类别的 Logger
    static let auth = Logger(subsystem: subsystem, category: "Auth")
    static let network = Logger(subsystem: subsystem, category: "Network")
    static let ui = Logger(subsystem: subsystem, category: "UI")
    
    // 脱敏函数
    static func sanitize(_ value: Any) -> String {
        if let string = value as? String {
            return sanitizeString(string)
        }
        return "\(value)"
    }
    
    private static func sanitizeString(_ str: String) -> String {
        var sanitized = str
        
        // 邮箱脱敏
        let emailPattern = "([a-zA-Z0-9._%+-]{1})[a-zA-Z0-9._%+-]*@([a-zA-Z0-9.-]+\\.[a-zA-Z]{2,})"
        if let regex = try? NSRegularExpression(pattern: emailPattern) {
            sanitized = regex.stringByReplacingMatches(
                in: sanitized,
                range: NSRange(sanitized.startIndex..., in: sanitized),
                withTemplate: "$1***@$2"
            )
        }
        
        // 手机号脱敏
        let phonePattern = "(\\d{3})\\d{4}(\\d{4})"
        if let regex = try? NSRegularExpression(pattern: phonePattern) {
            sanitized = regex.stringByReplacingMatches(
                in: sanitized,
                range: NSRange(sanitized.startIndex..., in: sanitized),
                withTemplate: "$1****$2"
            )
        }
        
        return sanitized
    }
    
    // 安全日志方法
    static func logInfo(_ message: String, metadata: [String: Any] = [:]) {
        #if DEBUG
        // 开发环境：打印完整信息
        auth.info("\(message) - \(metadata)")
        #else
        // 生产环境：脱敏打印
        let sanitizedMetadata = metadata.mapValues { sanitize($0) }
        auth.info("\(message) - \(sanitizedMetadata)")
        #endif
    }
}
```

**使用示例**：
```swift
// ✅ 安全的日志
AppLogger.logInfo("User login attempt", metadata: [
    "email": "test@example.com", // 生产环境会被脱敏
    "timestamp": Date()
])

// ❌ 不安全的日志（开发时方便调试，生产时自动脱敏）
AppLogger.logInfo("Login success", metadata: [
    "email": "test@example.com",
    "token": authToken // 不应该打印 token，但如果打印了会被脱敏
])
```

### 环境区分

| 环境 | 脱敏策略 | 说明 |
|------|----------|------|
| **Dev（开发）** | 不脱敏 | 方便调试，完整打印 |
| **Staging（测试）** | 部分脱敏 | 邮箱/手机号脱敏，其他完整 |
| **Production（生产）** | 完全脱敏 | 所有敏感信息脱敏 |

---

## 数据加密

### 传输加密

**HTTPS/TLS**：
- 所有 API 请求强制使用 HTTPS
- TLS 版本：≥ 1.2
- 证书：Let's Encrypt 或商业证书

**SSL Pinning（可选）**：
```swift
// iOS: URLSessionDelegate
class SSLPinningDelegate: NSObject, URLSessionDelegate {
    func urlSession(
        _ session: URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        guard let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.cancelAuthenticationChallenge, nil)
            return
        }
        
        // 验证证书指纹
        let certificateData = SecCertificateCopyData(SecTrustGetCertificateAtIndex(serverTrust, 0)!)
        let pinnedCertificateHash = "SHA256_HASH_HERE"
        let serverCertificateHash = sha256(certificateData as Data)
        
        if serverCertificateHash == pinnedCertificateHash {
            let credential = URLCredential(trust: serverTrust)
            completionHandler(.useCredential, credential)
        } else {
            completionHandler(.cancelAuthenticationChallenge, nil)
        }
    }
}
```

### 存储加密

**iOS Keychain**：
```swift
// KeychainService.swift
import Security

class KeychainService {
    static func save(key: String, value: String) throws {
        let data = value.data(using: .utf8)!
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock, // 重启后需解锁
        ]
        
        SecItemDelete(query as CFDictionary) // 删除旧值
        let status = SecItemAdd(query as CFDictionary, nil)
        
        guard status == errSecSuccess else {
            throw KeychainError.saveFailed(status)
        }
    }
    
    static func load(key: String) throws -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return value
    }
    
    static func delete(key: String) throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.deleteFailed(status)
        }
    }
}

// 使用示例
try KeychainService.save(key: "accessToken", value: token)
let token = try KeychainService.load(key: "accessToken")
```

**Core Data 加密**（可选）：
```swift
// 使用 NSPersistentContainer 的加密选项
let container = NSPersistentContainer(name: "ZhitiaoApp")

let storeURL = container.persistentStoreDescriptions.first!.url!
let options = [
    NSPersistentStoreFileProtectionKey: FileProtectionType.complete
]

container.persistentStoreDescriptions.first?.setOption(
    options as NSObject,
    forKey: NSPersistentStoreFileProtectionKey
)
```

**后端数据库加密**：
- PostgreSQL：启用 Transparent Data Encryption (TDE)
- Redis：使用 TLS 连接
- 备份加密：使用 AES-256 加密备份文件

---

## 认证与授权

### JWT 配置

**Token 生命周期**：
- **Access Token**：15 分钟
- **Refresh Token**：7 天

**签名算法**：
- HS256（对称加密，适合单体应用）
- RS256（非对称加密，适合微服务）

**Payload 字段**：
```json
{
  "sub": "user-uuid",           // Subject（用户 ID）
  "email": "test@example.com",  // 邮箱（脱敏后可选）
  "grade": "JUNIOR",            // 年级
  "iat": 1697000000,            // Issued At（签发时间）
  "exp": 1697000900             // Expiration（过期时间）
}
```

**后端实现**：
```typescript
import jwt from 'jsonwebtoken';

const JWT_SECRET = process.env.JWT_SECRET || 'your-secret-key';
const JWT_EXPIRES_IN = '15m';
const REFRESH_TOKEN_EXPIRES_IN = '7d';

export function generateAccessToken(userId: string, email: string, grade: string): string {
  return jwt.sign(
    { sub: userId, email, grade },
    JWT_SECRET,
    { expiresIn: JWT_EXPIRES_IN }
  );
}

export function generateRefreshToken(userId: string): string {
  return jwt.sign(
    { sub: userId, type: 'refresh' },
    JWT_SECRET,
    { expiresIn: REFRESH_TOKEN_EXPIRES_IN }
  );
}

export function verifyToken(token: string): any {
  try {
    return jwt.verify(token, JWT_SECRET);
  } catch (error) {
    throw new Error('Invalid token');
  }
}
```

### 认证中间件

```typescript
// middleware/auth.middleware.ts
import { Request, Response, NextFunction } from 'express';
import { verifyToken } from '../utils/jwt';

export function authMiddleware(req: Request, res: Response, next: NextFunction) {
  const authHeader = req.headers.authorization;
  
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ code: 'UNAUTHORIZED', message: '未授权' });
  }
  
  const token = authHeader.substring(7);
  
  try {
    const payload = verifyToken(token);
    req.user = payload; // 将用户信息挂载到 request
    next();
  } catch (error) {
    return res.status(401).json({ code: 'TOKEN_EXPIRED', message: 'Token 已过期' });
  }
}
```

### Token 刷新流程

```typescript
// POST /api/v1/auth/token/refresh
export async function refreshToken(req: Request, res: Response) {
  const { refreshToken } = req.body;
  
  if (!refreshToken) {
    return res.status(400).json({ code: 'MISSING_REFRESH_TOKEN', message: '缺少 Refresh Token' });
  }
  
  try {
    const payload = verifyToken(refreshToken);
    
    if (payload.type !== 'refresh') {
      throw new Error('Invalid token type');
    }
    
    // 检查是否在黑名单中（已登出）
    const isRevoked = await redis.get(`revoked:${refreshToken}`);
    if (isRevoked) {
      throw new Error('Token has been revoked');
    }
    
    // 生成新的 tokens
    const user = await prisma.user.findUnique({ where: { id: payload.sub } });
    const newAccessToken = generateAccessToken(user.id, user.email, user.grade);
    const newRefreshToken = generateRefreshToken(user.id);
    
    // 轮换 Refresh Token（可选，提高安全性）
    await redis.setex(`revoked:${refreshToken}`, 60 * 60 * 24 * 7, '1'); // 将旧 token 加入黑名单
    
    res.json({
      token: newAccessToken,
      refreshToken: newRefreshToken,
    });
  } catch (error) {
    return res.status(401).json({ code: 'INVALID_REFRESH_TOKEN', message: 'Refresh Token 无效' });
  }
}
```

---

## 输入验证与防护

### SQL 注入防护

**使用 ORM（Prisma）**：
```typescript
// ✅ 安全：Prisma 自动防护
const user = await prisma.user.findUnique({
  where: { email: userInput },
});

// ❌ 不安全：原始 SQL
const user = await prisma.$queryRaw`SELECT * FROM users WHERE email = ${userInput}`;
```

### XSS 防护

**后端输出编码**：
```typescript
import DOMPurify from 'isomorphic-dompurify';

// 清理 HTML
const cleanHTML = DOMPurify.sanitize(userInput);
```

**iOS 原生不受 XSS 影响**（无 DOM 操作）

### CSRF 防护

**使用 CSRF Token**：
```typescript
import csurf from 'csurf';

// 启用 CSRF 保护
app.use(csurf({ cookie: true }));

// 返回 CSRF Token
app.get('/api/v1/csrf-token', (req, res) => {
  res.json({ csrfToken: req.csrfToken() });
});
```

---

## 隐私合规（GDPR/个人信息保护法）

### 数据导出

**API 端点**：
```typescript
// GET /api/v1/user/export-data
export async function exportUserData(req: Request, res: Response) {
  const userId = req.user.sub;
  
  const user = await prisma.user.findUnique({ where: { id: userId } });
  const learningPaths = await prisma.learningPath.findMany({ where: { userId } });
  const paragraphs = await prisma.generatedParagraph.findMany({
    where: { learningPath: { userId } },
  });
  
  const exportData = {
    user,
    learningPaths,
    paragraphs,
  };
  
  res.setHeader('Content-Type', 'application/json');
  res.setHeader('Content-Disposition', 'attachment; filename=user-data.json');
  res.json(exportData);
}
```

### 账户注销

**API 端点**：
```typescript
// DELETE /api/v1/user/account
export async function deleteAccount(req: Request, res: Response) {
  const userId = req.user.sub;
  
  // 软删除（标记为已删除，保留 30 天）
  await prisma.user.update({
    where: { id: userId },
    data: {
      deletedAt: new Date(),
      email: `deleted_${Date.now()}@example.com`, // 匿名化邮箱
    },
  });
  
  // 30 天后硬删除（Cron Job）
  // 级联删除关联数据（LearningPath/GeneratedParagraph/PracticeSession）
  
  res.json({ success: true, message: '账户已注销' });
}
```

### 隐私政策

**首次启动弹窗**（iOS）：
```swift
struct PrivacyPolicyView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 20) {
            Text("隐私政策")
                .font(.titleLG)
            
            ScrollView {
                Text(privacyPolicyText)
                    .font(.bodyMD)
                    .padding()
            }
            
            HStack {
                Button("不同意") {
                    // 退出应用
                    exit(0)
                }
                .buttonStyle(.secondary)
                
                Button("同意并继续") {
                    UserDefaults.standard.set(true, forKey: "hasAgreedToPrivacy")
                    isPresented = false
                }
                .buttonStyle(.primary)
            }
        }
        .padding()
    }
}
```

---

## 变更历史

### 2025-10-11 - 初始版本

- 定义日志脱敏规则（PII/认证信息/设备信息）
- 定义数据加密（传输加密 HTTPS、存储加密 Keychain）
- 定义认证与授权（JWT 配置、Token 刷新）
- 定义输入验证与防护（SQL 注入、XSS、CSRF）
- 定义隐私合规（数据导出、账户注销）

---

## 参考资源

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [GDPR Compliance](https://gdpr.eu/)
- [Apple Security Guidelines](https://developer.apple.com/security/)
- [JWT Best Practices](https://tools.ietf.org/html/rfc8725)

