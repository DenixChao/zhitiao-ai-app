import Foundation

struct Quote: Identifiable, Hashable {
    let id: String
    let content: String
    let author: String
    let theme: String
    let difficulty: Difficulty
    let background: String
    let hotness: Int
    
    enum Difficulty: String, Codable {
        case primary = "PRIMARY"
        case junior = "JUNIOR"
        case senior = "SENIOR"
        
        var displayName: String {
            switch self {
            case .primary: return "小学"
            case .junior: return "初中"
            case .senior: return "高中"
            }
        }
    }
}

