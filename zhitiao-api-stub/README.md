# Zhitiao API Stub

Mock API server for Zhitiao iOS app frontend development.

## Features

- ✅ 100 high-quality quotes (高中适用，思辨性强)
- ✅ Progressive selection engine (3 rounds)
- ✅ AI paragraph generation (template-based mock)
- ✅ Practice scoring system
- ✅ Idempotency support
- ✅ CORS enabled

## Quick Start

### Install Dependencies

```bash
npm install
```

### Run Development Server

```bash
npm run dev
```

Server will start at `http://localhost:3000`

### Run Production Server

```bash
npm start
```

## API Endpoints

### Health Check

```bash
GET /api/v1/health
```

### Quotes

```bash
# Get all quotes (with filters)
GET /api/v1/quotes?page=1&size=20&theme=个人成长&difficulty=高中

# Get single quote
GET /api/v1/quotes/:id
```

### AI Generation

```bash
# Generate selection directions
POST /api/v1/ai/generate-directions
{
  "quoteId": "q001",
  "grade": "high_school",
  "round": 1,
  "previousSelections": []
}

# Generate paragraph
POST /api/v1/ai/generate-paragraph
{
  "quoteId": "q001",
  "selections": [...],
  "grade": "high_school",
  "wordCountRange": [180, 250],
  "idempotencyKey": "uuid"
}
```

### Practice

```bash
# Score practice session
POST /api/v1/practice/score
{
  "paragraphId": "para-123",
  "units": [
    { "content": "...", "quality": 0.9 }
  ]
}
```

## Deployment

### Deploy to Vercel

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel
```

## Tech Stack

- **Runtime**: Node.js 18+
- **Framework**: Express.js
- **Data**: JSON files (no database)
- **Deployment**: Vercel

## Development Notes

- All data is mocked (no real AI calls)
- Generation delay: 1.5-2.5 seconds (simulated)
- Idempotency cache: 5 minutes in-memory
- Score range: 85-95 (mock data)

## License

MIT

