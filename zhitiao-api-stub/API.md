# Zhitiao API Documentation

## Base URL

- **Development**: `http://localhost:3000/api/v1`
- **Production**: `https://zhitiao-api-stub.vercel.app/api/v1`

## Response Format

All endpoints follow this structure:

```json
{
  "success": true,
  "data": { ... },
  "error": null,
  "timestamp": "2025-10-17T10:00:00.000Z"
}
```

Error response:

```json
{
  "success": false,
  "data": null,
  "error": {
    "code": "ERROR_CODE",
    "message": "Error message"
  },
  "timestamp": "2025-10-17T10:00:00.000Z"
}
```

---

## Endpoints

### 1. Health Check

**GET** `/health`

Check API server health status.

**Response:**

```json
{
  "success": true,
  "data": {
    "status": "ok",
    "version": "1.0.0-stub",
    "environment": "development"
  }
}
```

---

### 2. Get Quotes (List)

**GET** `/quotes`

Retrieve a paginated list of quotes with optional filters.

**Query Parameters:**

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `page` | integer | 1 | Page number |
| `size` | integer | 20 | Items per page |
| `theme` | string | - | Filter by theme (个人成长, 社会责任, etc.) |
| `difficulty` | string | - | Filter by difficulty (高中, 初中, etc.) |
| `grade` | string | - | Filter by grade (high_school, middle_school) |
| `keyword` | string | - | Search in content, author, source |

**Example Request:**

```bash
GET /quotes?page=1&size=10&theme=个人成长&keyword=天行健
```

**Response:**

```json
{
  "success": true,
  "data": {
    "quotes": [
      {
        "id": "q001",
        "content": "天行健，君子以自强不息。",
        "author": "周易",
        "dynasty": "先秦",
        "source": "周易·乾卦·象传",
        "theme": "个人成长",
        "difficulty": "高中",
        "grade": "high_school"
      }
    ],
    "total": 100,
    "page": 1,
    "size": 10,
    "hasMore": true
  }
}
```

---

### 3. Get Quote (Single)

**GET** `/quotes/:id`

Retrieve a single quote by ID.

**URL Parameters:**

| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | string | Quote ID (e.g., "q001") |

**Example Request:**

```bash
GET /quotes/q001
```

**Response:**

```json
{
  "success": true,
  "data": {
    "id": "q001",
    "content": "天行健，君子以自强不息。",
    "author": "周易",
    "dynasty": "先秦",
    "source": "周易·乾卦·象传",
    "theme": "个人成长",
    "difficulty": "高中",
    "grade": "high_school"
  }
}
```

---

### 4. Generate Selection Directions

**POST** `/ai/generate-directions`

Generate AI-driven selection directions for progressive narrowing.

**Request Body:**

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `quoteId` | string | ✅ | Quote ID |
| `grade` | string | ✅ | Student grade (high_school) |
| `round` | integer | ✅ | Current round (1, 2, or 3) |
| `previousSelections` | array | ⬜ | Previous selections |

**Example Request:**

```json
{
  "quoteId": "q001",
  "grade": "high_school",
  "round": 1,
  "previousSelections": []
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "directions": [
      {
        "id": "d1-1",
        "dimension": "情感基调",
        "options": [
          {
            "id": "opt-1-1",
            "text": "激昂澎湃",
            "description": "充满激情与力量"
          },
          {
            "id": "opt-1-2",
            "text": "深沉内敛",
            "description": "内心深处的思考"
          }
        ]
      }
    ],
    "currentRound": 1,
    "nextRound": 2,
    "isComplete": false
  }
}
```

---

### 5. Generate Paragraph

**POST** `/ai/generate-paragraph`

Generate an AI paragraph based on quote and selections.

**Request Body:**

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `quoteId` | string | ✅ | Quote ID |
| `selections` | array | ⬜ | User selections from 3 rounds |
| `grade` | string | ⬜ | Student grade (default: high_school) |
| `wordCountRange` | array | ⬜ | [min, max] word count (default: [180, 250]) |
| `idempotencyKey` | string | ⬜ | Unique key for idempotent requests |

**Example Request:**

```json
{
  "quoteId": "q001",
  "selections": [
    {
      "round": 1,
      "dimension": "情感基调",
      "optionId": "opt-1-1",
      "optionText": "激昂澎湃"
    }
  ],
  "grade": "high_school",
  "wordCountRange": [180, 250],
  "idempotencyKey": "uuid-1234-5678"
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "paragraph": {
      "id": "para-1729123456789-abc123",
      "content": "在当今社会中，\"天行健，君子以自强不息。\"深刻地揭示了情感基调的重要性...",
      "wordCount": 220,
      "score": {
        "overall": 88,
        "dimensions": {
          "depth": 21,
          "expression": 23,
          "content": 22,
          "structure": 22
        },
        "level": "良好"
      },
      "suggestions": [
        "论述深刻，逻辑清晰，建议进一步丰富具体事例。",
        "语言表达流畅，可以尝试使用更多修辞手法增强表现力。"
      ],
      "generatedAt": "2025-10-17T10:00:00.000Z"
    },
    "traceId": "stub-1729123456789",
    "retrievalUsed": false
  }
}
```

**Idempotency:**

- If `idempotencyKey` is provided, the same request will return the cached result within 5 minutes.
- Use UUIDs for idempotency keys.

---

### 6. Score Practice Session

**POST** `/practice/score`

Score a recall practice session.

**Request Body:**

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `paragraphId` | string | ✅ | Paragraph ID |
| `units` | array | ✅ | Array of practice units |

**Example Request:**

```json
{
  "paragraphId": "para-1729123456789-abc123",
  "units": [
    {
      "content": "在当今社会中",
      "quality": 0.95
    },
    {
      "content": "天行健，君子以自强不息",
      "quality": 0.88
    }
  ]
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "score": {
      "accuracy": 0.92,
      "quality": 0.91,
      "speed": 0.85,
      "overall": 90
    },
    "feedback": "优秀！你的记忆准确度和质量都很高，继续保持！",
    "practiceTime": 45
  }
}
```

---

## Error Codes

| Code | Description |
|------|-------------|
| `NOT_FOUND` | Resource not found |
| `INVALID_ROUND` | Round must be 1, 2, or 3 |
| `INVALID_INPUT` | Invalid request parameters |
| `QUOTE_NOT_FOUND` | Quote ID not found |
| `SERVER_ERROR` | Internal server error |

---

## Rate Limiting

**Current (Stub)**: No rate limiting

**Future (Production)**: 
- 100 requests/minute per IP
- 1000 requests/day per API key

---

## Notes

- **Generation Delay**: 1.5-2.5 seconds (simulated AI processing)
- **Score Range**: 85-95 (mock data)
- **Cache TTL**: 5 minutes (idempotency)
- **Data Source**: JSON files (no database)

---

## Client Examples

### JavaScript (Fetch)

```javascript
const response = await fetch('http://localhost:3000/api/v1/quotes/q001');
const data = await response.json();
console.log(data.data.content);
```

### Swift (URLSession)

```swift
let url = URL(string: "http://localhost:3000/api/v1/quotes/q001")!
let (data, _) = try await URLSession.shared.data(from: url)
let quote = try JSONDecoder().decode(QuoteResponse.self, from: data)
print(quote.data.content)
```

---

## Support

For issues or questions, please refer to the main project documentation.

