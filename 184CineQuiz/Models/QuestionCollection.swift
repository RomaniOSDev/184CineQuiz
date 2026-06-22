import Foundation

struct QuestionCollection: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var questionIDs: [UUID]
    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        questionIDs: [UUID] = [],
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.questionIDs = questionIDs
        self.createdAt = createdAt
    }
}

struct QuestionPackInfo: Identifiable, Hashable {
    let id: String
    let name: String
    let description: String
    let questionCount: Int
}
