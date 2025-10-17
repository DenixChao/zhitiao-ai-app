import Foundation

enum Route: Hashable {
    case quoteList
    case quoteDetail(Quote)
    case quoteSearch
    case selection(Quote)
    case generation
    case generationResult(GeneratedParagraph)
    case settings
}

