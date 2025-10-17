const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Load mock data
const quotes = JSON.parse(fs.readFileSync(path.join(__dirname, 'data/quotes.json'), 'utf8'));
const directions = JSON.parse(fs.readFileSync(path.join(__dirname, 'data/directions.json'), 'utf8'));
const templates = JSON.parse(fs.readFileSync(path.join(__dirname, 'data/paragraph_templates.json'), 'utf8'));

// In-memory cache for idempotency
const generationCache = new Map();

// Utility: Response wrapper
const sendResponse = (res, data, error = null) => {
  res.json({
    success: !error,
    data: error ? null : data,
    error: error,
    timestamp: new Date().toISOString()
  });
};

// Utility: Random delay to simulate AI processing
const randomDelay = (min = 1500, max = 2500) => {
  return new Promise(resolve => setTimeout(resolve, min + Math.random() * (max - min)));
};

// Utility: Generate random score
const generateRandomScore = () => {
  const overall = 85 + Math.floor(Math.random() * 11); // 85-95
  const dimensions = {
    depth: Math.floor(overall * 0.23 + Math.random() * 3),      // 思想深刻 ~23%
    expression: Math.floor(overall * 0.25 + Math.random() * 2), // 表达准确 ~25%
    content: Math.floor(overall * 0.24 + Math.random() * 2),    // 内容充实 ~24%
    structure: Math.floor(overall * 0.23 + Math.random() * 3)   // 结构完整 ~23%
  };
  
  const level = overall >= 90 ? '优秀' : overall >= 85 ? '良好' : overall >= 70 ? '及格' : '待提升';
  
  return { overall, dimensions, level };
};

// Utility: Generate paragraph from template
const generateParagraph = (quote, selections, wordCountRange) => {
  const template = templates[Math.floor(Math.random() * templates.length)];
  
  // Mock variable replacements (comprehensive)
  const replacements = {
    '{名句}': `"${quote.content}"`,
    '{时代背景}': '当今社会',
    '{核心道理}': selections.length > 0 ? `${selections[0].dimension}的重要性` : '人生哲理',
    '{启示内容}': '无论何时何地，我们都应该保持积极向上的态度',
    '{展开论述}': '正如古人所言，只有不断努力，才能取得成功。',
    '{行动建议}': '坚定信念，勇往直前',
    '{期望结果}': '实现自己的人生价值',
    '{提醒内容}': '成功需要持之以恒的努力',
    '{历史案例}': '古往今来的成功者无不是经过艰苦奋斗才达到目标',
    '{未来展望}': '在新时代背景下，这一道理依然闪耀着智慧的光芒',
    '{具体行动}': '勤奋学习，不断进取',
    '{实现目标}': '成就卓越的人生',
    '{具体情境}': '学习和生活中的困难',
    '{哲理阐释}': '这句话蕴含着深刻的人生智慧。',
    '{类比事例}': '就像运动员经过刻苦训练才能在赛场上取得佳绩',
    '{具体做法}': '制定目标，脚踏实地地努力',
    '{达成目标}': '实现梦想',
    '{人生价值}': '个人的社会价值',
    '{深层含义}': '奋斗是通往成功的必经之路',
    '{个人层面分析}': '它告诉我们要不断提升自己',
    '{社会层面分析}': '它提醒我们要承担社会责任',
    '{总结升华}': '由此可见，这句话具有跨越时代的意义。',
    '{呼吁行动}': '让我们践行这一理念',
    '{引入论述}': '历史和现实都证明了这一道理的正确性。',
    '{具体事例}': '许多成功人士正是凭借坚韧不拔的精神',
    '{原因分析}': '他们始终坚持不懈',
    '{取得成就}': '最终实现了自己的理想',
    '{行动方向}': '在各自的岗位上发光发热',
    '{照亮对象}': '我们前行的道路',
    '{当代背景}': '快速发展',
    '{现实意义}': '这句话仍然具有重要的指导意义',
    '{对比论证}': '与那些半途而废的人相比，坚持者终将收获成功。',
    '{观点总结}': '持之以恒是成功的关键',
    '{核心观点}': '成功来自于不懈的努力',
    '{正面论证}': '如果我们能够坚持不懈，就一定能够达成目标。',
    '{反面论证}': '如果轻言放弃，则注定一事无成',
    '{总结陈词}': '唯有坚持不懈',
    '{理想境界}': '成就辉煌的人生',
    '{道理阐述}': '成功需要持续的努力和坚持',
    '{递进论述一}': '首先，我们要树立明确的目标',
    '{递进论述二}': '其次，我们要制定切实可行的计划',
    '{递进论述三}': '最后，我们要坚持不懈地付诸实践',
    '{思考主题}': '如何实现人生价值',
    '{情境一}': '面对学习中的困难',
    '{情境二}': '面对生活中的挑战',
    '{共同要求}': '保持坚韧不拔的精神',
    '{升华主题}': '这正是中华民族优秀传统文化的体现。',
    '{回应名句}': '我们应当铭记先贤的教诲',
    '{身份定位}': '古代先贤',
    '{普遍意义}': '适用于所有人',
    '{多角度分析}': '从不同角度来看，这句话都具有深刻的启示。',
    '{推导结论}': '坚持不懈是成功的基石',
    '{实践呼吁}': '将其转化为实际行动'
  };
  
  // Replace all placeholders
  let content = template.template;
  for (const [key, value] of Object.entries(replacements)) {
    content = content.replaceAll(key, value);
  }
  
  // Remove any remaining unreplaced placeholders
  content = content.replace(/\{[^}]+\}/g, '');
  
  // Trim to word count range
  const targetLength = Math.floor(wordCountRange[0] + Math.random() * (wordCountRange[1] - wordCountRange[0]));
  if (content.length > targetLength) {
    content = content.substring(0, targetLength) + '。';
  } else if (content.length < wordCountRange[0]) {
    // Pad with additional content if too short
    content += '这正是这句名言所要传达的核心思想，值得我们深思和践行。';
  }
  
  return content;
};

// ==================== API Routes ====================

// Health Check
app.get('/api/v1/health', (req, res) => {
  sendResponse(res, {
    status: 'ok',
    version: '1.0.0-stub',
    environment: 'development'
  });
});

// Get all quotes (with filters)
app.get('/api/v1/quotes', (req, res) => {
  try {
    const { page = 1, size = 20, theme, difficulty, grade, keyword } = req.query;
    
    let filtered = [...quotes];
    
    // Apply filters
    if (theme) {
      filtered = filtered.filter(q => q.theme === theme);
    }
    if (difficulty) {
      filtered = filtered.filter(q => q.difficulty === difficulty);
    }
    if (grade) {
      filtered = filtered.filter(q => q.grade === grade);
    }
    if (keyword) {
      const kw = keyword.toLowerCase();
      filtered = filtered.filter(q =>
        q.content.toLowerCase().includes(kw) ||
        q.author.toLowerCase().includes(kw) ||
        (q.source && q.source.toLowerCase().includes(kw))
      );
    }
    
    // Pagination
    const startIndex = (page - 1) * size;
    const endIndex = startIndex + parseInt(size);
    const paginatedQuotes = filtered.slice(startIndex, endIndex);
    
    sendResponse(res, {
      quotes: paginatedQuotes,
      total: filtered.length,
      page: parseInt(page),
      size: parseInt(size),
      hasMore: endIndex < filtered.length
    });
  } catch (error) {
    sendResponse(res, null, { code: 'SERVER_ERROR', message: error.message });
  }
});

// Get single quote by ID
app.get('/api/v1/quotes/:id', (req, res) => {
  try {
    const quote = quotes.find(q => q.id === req.params.id);
    
    if (!quote) {
      return res.status(404).json({
        success: false,
        data: null,
        error: { code: 'NOT_FOUND', message: 'Quote not found' },
        timestamp: new Date().toISOString()
      });
    }
    
    sendResponse(res, quote);
  } catch (error) {
    sendResponse(res, null, { code: 'SERVER_ERROR', message: error.message });
  }
});

// Generate selection directions
app.post('/api/v1/ai/generate-directions', (req, res) => {
  try {
    const { quoteId, grade, round = 1, previousSelections = [] } = req.body;
    
    // Validate round
    if (round < 1 || round > 3) {
      return res.status(400).json({
        success: false,
        data: null,
        error: { code: 'INVALID_ROUND', message: 'Round must be between 1 and 3' },
        timestamp: new Date().toISOString()
      });
    }
    
    // Get directions for the round
    const roundKey = `round${round}`;
    const roundDirections = directions[roundKey];
    
    // Randomly select one direction from the round
    const selectedDirection = roundDirections[Math.floor(Math.random() * roundDirections.length)];
    
    sendResponse(res, {
      directions: [selectedDirection],
      currentRound: round,
      nextRound: round < 3 ? round + 1 : null,
      isComplete: round === 3
    });
  } catch (error) {
    sendResponse(res, null, { code: 'SERVER_ERROR', message: error.message });
  }
});

// Generate paragraph (with idempotency)
app.post('/api/v1/ai/generate-paragraph', async (req, res) => {
  try {
    const { quoteId, selections = [], grade = 'high_school', idempotencyKey, wordCountRange = [180, 250] } = req.body;
    
    // Check idempotency cache
    if (idempotencyKey && generationCache.has(idempotencyKey)) {
      console.log(`[CACHE HIT] Returning cached result for ${idempotencyKey}`);
      return sendResponse(res, generationCache.get(idempotencyKey));
    }
    
    // Find quote
    const quote = quotes.find(q => q.id === quoteId);
    if (!quote) {
      return res.status(404).json({
        success: false,
        data: null,
        error: { code: 'QUOTE_NOT_FOUND', message: 'Quote not found' },
        timestamp: new Date().toISOString()
      });
    }
    
    // Simulate AI processing delay
    await randomDelay(1500, 2500);
    
    // Generate paragraph
    const content = generateParagraph(quote, selections, wordCountRange);
    const score = generateRandomScore();
    
    const result = {
      paragraph: {
        id: `para-${Date.now()}-${Math.random().toString(36).substr(2, 9)}`,
        content: content,
        wordCount: content.length,
        score: score,
        suggestions: [
          '论述深刻，逻辑清晰，建议进一步丰富具体事例。',
          '语言表达流畅，可以尝试使用更多修辞手法增强表现力。',
          '整体结构完整，结尾部分可以更加有力地呼应开头。'
        ],
        generatedAt: new Date().toISOString()
      },
      traceId: `stub-${Date.now()}`,
      retrievalUsed: false
    };
    
    // Cache result
    if (idempotencyKey) {
      generationCache.set(idempotencyKey, result);
      // Clear cache after 5 minutes
      setTimeout(() => generationCache.delete(idempotencyKey), 5 * 60 * 1000);
    }
    
    sendResponse(res, result);
  } catch (error) {
    sendResponse(res, null, { code: 'SERVER_ERROR', message: error.message });
  }
});

// Score practice session
app.post('/api/v1/practice/score', (req, res) => {
  try {
    const { paragraphId, units = [] } = req.body;
    
    if (!units || units.length === 0) {
      return res.status(400).json({
        success: false,
        data: null,
        error: { code: 'INVALID_INPUT', message: 'Units array is required' },
        timestamp: new Date().toISOString()
      });
    }
    
    // Calculate scores
    const totalUnits = units.length;
    const qualitySum = units.reduce((sum, unit) => sum + (unit.quality || 0), 0);
    const accuracy = 0.85 + Math.random() * 0.12; // 85%-97%
    const quality = qualitySum / totalUnits;
    const speed = 0.75 + Math.random() * 0.2; // 75%-95%
    const overall = Math.round((accuracy * 0.4 + quality * 0.4 + speed * 0.2) * 100);
    
    sendResponse(res, {
      score: {
        accuracy: Math.round(accuracy * 100) / 100,
        quality: Math.round(quality * 100) / 100,
        speed: Math.round(speed * 100) / 100,
        overall: overall
      },
      feedback: overall >= 90
        ? '优秀！你的记忆准确度和质量都很高，继续保持！'
        : overall >= 75
        ? '良好！大部分内容记忆准确，继续加油！'
        : '还需努力！建议多复习几遍，加深记忆。',
      practiceTime: Math.floor(units.length * 15 + Math.random() * 30) // seconds
    });
  } catch (error) {
    sendResponse(res, null, { code: 'SERVER_ERROR', message: error.message });
  }
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({
    success: false,
    data: null,
    error: { code: 'NOT_FOUND', message: 'Endpoint not found' },
    timestamp: new Date().toISOString()
  });
});

// Error handler
app.use((err, req, res, next) => {
  console.error('[ERROR]', err);
  res.status(500).json({
    success: false,
    data: null,
    error: { code: 'SERVER_ERROR', message: err.message },
    timestamp: new Date().toISOString()
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`✅ Zhitiao API Stub server running on http://localhost:${PORT}`);
  console.log(`📚 Loaded ${quotes.length} quotes`);
  console.log(`🎯 API Base URL: http://localhost:${PORT}/api/v1`);
  console.log(`📖 Health Check: http://localhost:${PORT}/api/v1/health`);
});

