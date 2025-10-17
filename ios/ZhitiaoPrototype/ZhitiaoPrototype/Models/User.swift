import Foundation

struct User: Identifiable, Hashable {
    let id: String
    let email: String
    let emailVerified: Bool
    let nickname: String?
    let grade: Grade
    let level: Int
    let experience: Int
    let createdAt: Date
    let lastLoginAt: Date?
    
    enum Grade: String, Codable {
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

