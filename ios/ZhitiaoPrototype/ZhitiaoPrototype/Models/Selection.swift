import Foundation

struct SelectionOption: Identifiable, Hashable {
    let id: String
    let dimension: String
    let level: String
    let description: String?
    
    init(id: String, dimension: String, level: String, description: String? = nil) {
        self.id = id
        self.dimension = dimension
        self.level = level
        self.description = description
    }
}

