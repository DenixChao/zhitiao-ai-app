# AI 服务接入指南

**版本**：v1.0.0  
**最后更新**：2025-10-11  
**维护者**：后端团队

---

## 文档说明

本文档定义 AI 服务的接入方式、配置管理、Fallback 策略、成本控制和监控方案。

---

## AI 模型选择

### 主模型：DeepSeek v3

**选择理由**：
- 中文语义理解能力强
- 成本相对较低
- API 响应速度快（p95 < 3s）

**接入方式**：
- **官方 API**（推荐）：使用 DeepSeek 官方提供的 API 服务
- **第三方代理**（备选）：如 OpenRouter、AI Gateway
- **自托管**（不推荐）：需要 GPU 资源，运维成本高

**API 文档**：
- 官方文档：https://platform.deepseek.com/docs
- API Key 申请：https://platform.deepseek.com/api_keys

### 备用模型：OpenAI GPT-4o-mini

**使用场景**：
- DeepSeek 服务不可用时自动切换
- 用于生成质量对比测试

**接入方式**：
- OpenAI 官方 API
- API Key 申请：https://platform.openai.com/api-keys

---

## 配置管理

### 环境变量

```bash
# .env
# DeepSeek 配置
DEEPSEEK_API_KEY=sk-xxx
DEEPSEEK_API_BASE=https://api.deepseek.com/v1
DEEPSEEK_MODEL=deepseek-chat

# OpenAI 配置（备用）
OPENAI_API_KEY=sk-xxx
OPENAI_API_BASE=https://api.openai.com/v1
OPENAI_MODEL=gpt-4o-mini

# AI 服务通用配置
AI_TIMEOUT_MS=15000           # 请求超时时间（15s）
AI_MAX_RETRIES=2              # 最大重试次数
AI_ENABLE_FALLBACK=true       # 是否启用 Fallback
AI_PRIMARY_PROVIDER=deepseek  # 主要提供商
AI_FALLBACK_PROVIDER=openai   # 备用提供商
```

### Feature Flag

```typescript
// config/feature-flags.ts
export const AI_FEATURES = {
  enableRAG: process.env.ENABLE_RAG === 'true',           // 是否启用 RAG
  enableFallback: process.env.AI_ENABLE_FALLBACK === 'true',  // 是否启用备用模型
  primaryProvider: process.env.AI_PRIMARY_PROVIDER || 'deepseek',
  fallbackProvider: process.env.AI_FALLBACK_PROVIDER || 'openai',
};
```

---

## API 集成

### 1. 文段生成（Generate Paragraph）

**功能**：根据名句、选择路径、年级生成文段

**调用示例**（DeepSeek）：

```typescript
import Anthropic from '@anthropic-ai/sdk';

interface GenerateRequest {
  quoteId: string;
  quoteContent: string;
  selections: Selection[];
  grade: 'PRIMARY' | 'JUNIOR' | 'SENIOR';
  wordCountRange: { min: number; max: number };
}

async function generateParagraph(req: GenerateRequest): Promise<string> {
  const prompt = buildPrompt(req);
  
  const response = await fetch(`${process.env.DEEPSEEK_API_BASE}/chat/completions`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${process.env.DEEPSEEK_API_KEY}`,
    },
    body: JSON.stringify({
      model: process.env.DEEPSEEK_MODEL,
      messages: [
        { role: 'system', content: '你是一位专业的语文老师...' },
        { role: 'user', content: prompt }
      ],
      temperature: 0.7,
      max_tokens: 800,
    }),
    signal: AbortSignal.timeout(15000), // 15s 超时
  });
  
  const data = await response.json();
  return data.choices[0].message.content;
}

function buildPrompt(req: GenerateRequest): string {
  const { quoteContent, selections, grade, wordCountRange } = req;
  
  const selectionsText = selections
    .map(s => `${s.dimension}: ${s.selectedLevel}`)
    .join('\n');
  
  return `
请根据以下名句和学生的选择，生成一段作文：

名句：${quoteContent}
学生年级：${grade}
学生选择：
${selectionsText}

要求：
1. 字数：${wordCountRange.min}-${wordCountRange.max}字
2. 紧扣名句主题
3. 符合学生年级水平
4. 语言流畅，逻辑清晰

请直接输出作文内容，不要包含任何解释或标题。
`.trim();
}
```

### 2. 评分（Score Paragraph）

**功能**：对生成的文段进行四维度评分

**调用示例**：

```typescript
interface ScoreRequest {
  quoteContent: string;
  paragraph: string;
  grade: 'PRIMARY' | 'JUNIOR' | 'SENIOR';
}

interface ScoreResponse {
  overall: number;  // 0-100
  dimensions: {
    ideaDepth: number;              // 思想深刻 (0-25)
    expressionAccuracy: number;     // 表达准确 (0-25)
    contentRichness: number;        // 内容充实 (0-25)
    structureCompleteness: number;  // 结构完整 (0-25)
  };
  suggestions: string[];
}

async function scoreParagraph(req: ScoreRequest): Promise<ScoreResponse> {
  const prompt = `
请对以下作文进行评分：

名句：${req.quoteContent}
作文：${req.paragraph}
年级：${req.grade}

请从以下四个维度评分（每个维度 0-25 分）：
1. 思想深刻：对名句理解的深度
2. 表达准确：语言表达的准确性
3. 内容充实：内容的丰富程度
4. 结构完整：文章结构的完整性

请以 JSON 格式返回评分和建议：
{
  "dimensions": {
    "ideaDepth": 20,
    "expressionAccuracy": 22,
    "contentRichness": 23,
    "structureCompleteness": 21
  },
  "suggestions": ["建议1", "建议2"]
}
`.trim();

  const response = await fetch(`${process.env.DEEPSEEK_API_BASE}/chat/completions`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${process.env.DEEPSEEK_API_KEY}`,
    },
    body: JSON.stringify({
      model: process.env.DEEPSEEK_MODEL,
      messages: [
        { role: 'system', content: '你是一位专业的语文评分老师，擅长客观公正地评价学生作文。' },
        { role: 'user', content: prompt }
      ],
      temperature: 0.3, // 降低随机性，提高一致性
      max_tokens: 500,
      response_format: { type: 'json_object' }, // 强制 JSON 输出
    }),
    signal: AbortSignal.timeout(10000),
  });
  
  const data = await response.json();
  const result = JSON.parse(data.choices[0].message.content);
  
  // 计算总分
  const overall = Object.values(result.dimensions).reduce((a, b) => a + b, 0);
  
  return {
    overall,
    dimensions: result.dimensions,
    suggestions: result.suggestions || [],
  };
}
```

### 3. 选择方向生成（Generate Directions）

**功能**：根据名句和已有选择，生成下一轮选择维度与选项（V1.0 可选，可使用规则引擎）

**V1.0 规则引擎示例**：

```typescript
const DIRECTION_TEMPLATES = {
  round1: {
    dimension: '情感基调',
    options: ['积极向上', '深沉内敛', '激昂热烈']
  },
  round2: {
    dimension: '写作角度',
    options: ['第一人称', '第三人称']
  },
  round3: {
    dimension: '表达风格',
    options: ['细腻描写', '简洁有力', '华丽辞藻', '朴实无华']
  },
};

function generateDirections(round: number): Direction {
  return DIRECTION_TEMPLATES[`round${round}`];
}
```

**V2.0 AI 生成示例**（待实现）：

```typescript
async function generateDirectionsWithAI(
  quoteContent: string,
  previousSelections: Selection[],
  round: number
): Promise<Direction> {
  const prompt = `
根据名句和学生已有选择，生成第 ${round} 轮的选择维度和选项。

名句：${quoteContent}
已有选择：${JSON.stringify(previousSelections)}

要求：
1. 维度应该有助于引导学生深入思考
2. 选项数量：2-4 个
3. 选项应该互斥且覆盖主要方向

返回 JSON 格式：
{
  "dimension": "维度名称",
  "options": ["选项1", "选项2", "选项3"]
}
`.trim();

  // ... AI 调用逻辑
}
```

---

## Fallback 策略

### 自动切换逻辑

```typescript
class AIService {
  async generateWithFallback(request: GenerateRequest): Promise<string> {
    try {
      // 尝试主模型
      return await this.callPrimaryProvider(request);
    } catch (error) {
      if (this.shouldFallback(error)) {
        console.warn(`Primary provider failed, falling back to ${AI_FEATURES.fallbackProvider}`, error);
        
        // 记录 Fallback 事件
        await this.trackEvent('ai_fallback', {
          primaryProvider: AI_FEATURES.primaryProvider,
          fallbackProvider: AI_FEATURES.fallbackProvider,
          errorType: error.constructor.name,
        });
        
        // 切换到备用模型
        return await this.callFallbackProvider(request);
      }
      throw error;
    }
  }
  
  private shouldFallback(error: Error): boolean {
    // 以下情况触发 Fallback：
    // 1. 网络超时
    // 2. 5xx 服务器错误
    // 3. 429 限流错误
    return (
      error.name === 'TimeoutError' ||
      (error as any).status >= 500 ||
      (error as any).status === 429
    );
  }
  
  private async callPrimaryProvider(request: GenerateRequest): Promise<string> {
    if (AI_FEATURES.primaryProvider === 'deepseek') {
      return await this.callDeepSeek(request);
    } else if (AI_FEATURES.primaryProvider === 'openai') {
      return await this.callOpenAI(request);
    }
    throw new Error(`Unknown provider: ${AI_FEATURES.primaryProvider}`);
  }
  
  private async callFallbackProvider(request: GenerateRequest): Promise<string> {
    if (AI_FEATURES.fallbackProvider === 'openai') {
      return await this.callOpenAI(request);
    } else if (AI_FEATURES.fallbackProvider === 'deepseek') {
      return await this.callDeepSeek(request);
    }
    throw new Error(`Unknown fallback provider: ${AI_FEATURES.fallbackProvider}`);
  }
}
```

### Fallback 决策矩阵

| 错误类型 | 是否 Fallback | 重试次数 | 说明 |
|----------|---------------|----------|------|
| 网络超时（Timeout） | ✅ 是 | 2 次 | 主模型超时后，重试 2 次，失败则切换 |
| 5xx 服务器错误 | ✅ 是 | 1 次 | 服务器错误立即切换 |
| 429 限流错误 | ✅ 是 | 0 次 | 配额用尽，直接切换 |
| 4xx 客户端错误（除 429） | ❌ 否 | 0 次 | 请求参数错误，切换也无用 |
| 401 认证错误 | ❌ 否 | 0 次 | API Key 错误，需人工介入 |

---

## 成本控制

### Token 消耗估算

**生成文段**：
- Prompt：约 200 tokens
- 输出：约 300-400 tokens（按 200 字计算）
- 单次总计：约 600 tokens

**评分**：
- Prompt：约 150 tokens
- 输出：约 100 tokens
- 单次总计：约 250 tokens

**单次完整流程（生成+评分）**：约 850 tokens

### 费用估算（DeepSeek）

**价格**（假设，具体以官方为准）：
- 输入：$0.001 / 1K tokens
- 输出：$0.002 / 1K tokens

**月度费用估算**（1000 DAU，每天每人生成 3 次）：
- 每天生成次数：1000 × 3 = 3000 次
- 每天 tokens：3000 × 850 = 2,550,000 tokens
- 每月 tokens：2,550,000 × 30 = 76,500,000 tokens
- 每月费用（输入）：76,500 × 0.5 × 0.001 ≈ $38
- 每月费用（输出）：76,500 × 0.5 × 0.002 ≈ $77
- **总计**：约 $115/月

**扩展预估**：
- 10K DAU：约 $1,150/月
- 100K DAU：约 $11,500/月

### 配额管理

**限流策略**：
- 单用户每日生成次数：3 次/名句（硬限制）
- 单用户每小时生成次数：10 次（防止滥用）
- 全局 QPS 限制：50 QPS（根据预算调整）

**配额监控**：
```typescript
interface QuotaConfig {
  dailyLimitPerQuote: 3;      // 每名句每日限制
  hourlyLimitPerUser: 10;     // 每用户每小时限制
  globalQPS: 50;              // 全局 QPS 限制
}

class QuotaManager {
  async checkQuota(userId: string, quoteId: string): Promise<boolean> {
    // 检查每日配额
    const dailyCount = await redis.get(`quota:daily:${userId}:${quoteId}`);
    if (dailyCount && parseInt(dailyCount) >= 3) {
      throw new BusinessError('QUOTA_EXCEEDED', '今日生成次数已用尽');
    }
    
    // 检查每小时配额
    const hourlyCount = await redis.get(`quota:hourly:${userId}`);
    if (hourlyCount && parseInt(hourlyCount) >= 10) {
      throw new BusinessError('RATE_LIMIT', '请求过于频繁，请稍后再试');
    }
    
    return true;
  }
  
  async incrementQuota(userId: string, quoteId: string): Promise<void> {
    // 增加每日计数（自然日过期）
    const dailyKey = `quota:daily:${userId}:${quoteId}`;
    await redis.incr(dailyKey);
    await redis.expireAt(dailyKey, getEndOfDay());
    
    // 增加每小时计数
    const hourlyKey = `quota:hourly:${userId}`;
    await redis.incr(hourlyKey);
    await redis.expire(hourlyKey, 3600); // 1 小时
  }
}

function getEndOfDay(): number {
  const now = new Date();
  const endOfDay = new Date(now.getFullYear(), now.getMonth(), now.getDate() + 1);
  return Math.floor(endOfDay.getTime() / 1000);
}
```

---

## 内容审核

### 审核策略

**前置审核**（生成前）：
- 检查用户输入（名句、选择）是否包含敏感词
- 使用关键词过滤（正则表达式 + 敏感词库）

**后置审核**（生成后）：
- 检查 AI 生成内容是否包含敏感信息
- 使用 AI 审核（调用内容审核 API）

### 审核接口

**第三方审核服务**（推荐）：
- 腾讯云天御：https://cloud.tencent.com/product/tms
- 阿里云内容安全：https://www.aliyun.com/product/lvwang
- 华为云内容审核：https://www.huaweicloud.com/product/moderation.html

**审核示例**：

```typescript
interface ModerationResult {
  pass: boolean;
  reason?: string;
  suggestion: 'pass' | 'review' | 'block';
}

async function moderateContent(text: string): Promise<ModerationResult> {
  // 前置关键词过滤
  if (containsSensitiveKeywords(text)) {
    return {
      pass: false,
      reason: '内容包含敏感词',
      suggestion: 'block',
    };
  }
  
  // 调用第三方审核服务
  const response = await fetch('https://api.moderation-service.com/v1/text', {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${process.env.MODERATION_API_KEY}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({ text }),
  });
  
  const result = await response.json();
  
  return {
    pass: result.suggestion === 'pass',
    reason: result.reason,
    suggestion: result.suggestion,
  };
}

function containsSensitiveKeywords(text: string): boolean {
  const sensitiveKeywords = [
    // 政治敏感词
    // 暴力敏感词
    // 色情敏感词
    // ...
  ];
  
  return sensitiveKeywords.some(keyword => text.includes(keyword));
}
```

---

## 监控与告警

### 关键指标

| 指标 | 目标 | 告警阈值 |
|------|------|----------|
| AI 生成成功率 | > 95% | < 90% |
| AI 生成延迟（p95） | < 5s | > 8s |
| Fallback 触发率 | < 5% | > 10% |
| 内容审核拦截率 | < 1% | > 5% |
| 每日 Token 消耗 | 预算内 | > 预算 120% |

### 埋点事件

```typescript
// AI 生成开始
track('ai_generate_start', {
  quoteId: string,
  grade: string,
  provider: 'deepseek' | 'openai',
  enableRAG: boolean,
});

// AI 生成成功
track('ai_generate_success', {
  quoteId: string,
  grade: string,
  provider: 'deepseek' | 'openai',
  durationMs: number,
  tokenCount: number,
  traceId: string,
});

// AI 生成失败
track('ai_generate_failure', {
  quoteId: string,
  grade: string,
  provider: 'deepseek' | 'openai',
  errorType: string,
  errorMessage: string,
});

// Fallback 触发
track('ai_fallback', {
  primaryProvider: string,
  fallbackProvider: string,
  errorType: string,
});

// 内容审核拦截
track('content_moderation_blocked', {
  stage: 'pre' | 'post',
  reason: string,
});
```

### 监控面板（Grafana/Datadog）

**Dashboard 模板**：

```yaml
Dashboard: AI Service Monitor

Panels:
  - Title: 生成成功率
    Query: sum(ai_generate_success) / sum(ai_generate_start) * 100
    Visualization: Gauge
    Threshold: 
      - < 90%: Red
      - 90-95%: Yellow
      - > 95%: Green
  
  - Title: 生成延迟（p95）
    Query: histogram_quantile(0.95, ai_generate_duration_ms)
    Visualization: Graph
    Threshold:
      - > 8000ms: Red
      - 5000-8000ms: Yellow
      - < 5000ms: Green
  
  - Title: Fallback 触发率
    Query: sum(ai_fallback) / sum(ai_generate_start) * 100
    Visualization: Gauge
    Threshold:
      - > 10%: Red
      - 5-10%: Yellow
      - < 5%: Green
  
  - Title: 每日 Token 消耗
    Query: sum(ai_generate_success{}.tokenCount)
    Visualization: Graph
    
  - Title: 提供商分布
    Query: count by (provider)
    Visualization: Pie Chart
```

---

## 故障排查

### 常见问题

#### 1. API 调用失败（401 Unauthorized）

**原因**：API Key 无效或过期

**解决**：
```bash
# 检查环境变量
echo $DEEPSEEK_API_KEY

# 测试 API Key
curl -X POST https://api.deepseek.com/v1/chat/completions \
  -H "Authorization: Bearer $DEEPSEEK_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"deepseek-chat","messages":[{"role":"user","content":"test"}]}'
```

#### 2. 生成超时（Timeout）

**原因**：网络延迟或模型响应慢

**解决**：
- 增加超时时间（15s → 20s）
- 检查网络连接
- 切换到备用模型

#### 3. 配额用尽（429 Too Many Requests）

**原因**：API 配额达到上限

**解决**：
- 检查当前配额使用情况
- 升级套餐或购买更多配额
- 启用 Fallback 到备用模型

#### 4. 生成内容被审核拦截

**原因**：内容包含敏感词或违规内容

**解决**：
- 检查审核日志，定位敏感词
- 优化 Prompt，避免生成敏感内容
- 调整审核阈值（如果误拦截）

---

## 变更历史

### 2025-10-11 - 初始版本

- 定义 AI 服务接入方式（DeepSeek 主 + OpenAI 备用）
- 定义配置管理（环境变量 + Feature Flag）
- 定义 Fallback 策略
- 定义成本控制与配额管理
- 定义内容审核策略
- 定义监控与告警指标

---

## 参考资源

- [DeepSeek API 文档](https://platform.deepseek.com/docs)
- [OpenAI API 文档](https://platform.openai.com/docs)
- [腾讯云内容审核](https://cloud.tencent.com/product/tms)
- [Prompt Engineering Guide](https://www.promptingguide.ai/)

