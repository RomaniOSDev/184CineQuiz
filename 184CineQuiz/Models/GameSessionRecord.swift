import Foundation

struct GameSessionRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    let modeTitle: String
    let score: Int
    let total: Int
    let duration: TimeInterval
    let questionIDs: [UUID]
    let answerResults: [Bool]

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        modeTitle: String,
        score: Int,
        total: Int,
        duration: TimeInterval,
        questionIDs: [UUID],
        answerResults: [Bool]
    ) {
        self.id = id
        self.date = date
        self.modeTitle = modeTitle
        self.score = score
        self.total = total
        self.duration = duration
        self.questionIDs = questionIDs
        self.answerResults = answerResults
    }
}
