import Foundation

struct LeaderboardEntry: Identifiable, Codable, Hashable {
    let id: UUID
    var playerName: String
    var score: Int
    var questionsCount: Int
    var date: Date
    var modeLabel: String = "Standard"

    init(
        id: UUID = UUID(),
        playerName: String,
        score: Int,
        questionsCount: Int,
        date: Date = Date(),
        modeLabel: String = "Standard"
    ) {
        self.id = id
        self.playerName = playerName
        self.score = score
        self.questionsCount = questionsCount
        self.date = date
        self.modeLabel = modeLabel
    }
}
