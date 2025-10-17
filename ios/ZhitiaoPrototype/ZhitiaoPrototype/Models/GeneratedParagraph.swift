import Foundation

struct GeneratedParagraph: Identifiable, Hashable {
    let id: String
    let content: String
    let wordCount: Int
    let overallScore: Int
    let dimensions: ScoreDimensions
    let suggestions: [String]
    let traceId: String
    let createdAt: Date
}

struct ScoreDimensions: Hashable {
    let ideaDepth: Int              // 思想深刻 (0-25)
    let expressionAccuracy: Int      // 表达准确 (0-25)
    let contentRichness: Int         // 内容充实 (0-25)
    let structureCompleteness: Int   // 结构完整 (0-25)
}

