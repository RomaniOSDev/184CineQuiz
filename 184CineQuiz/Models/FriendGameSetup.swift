import Foundation

struct FriendGameSetup: Hashable, Codable {
    enum Style: String, Codable, Hashable, CaseIterable {
        case hotSeat = "Hot Seat"
        case tournament = "Tournament"
    }

    var style: Style
    var playerNames: [String]
    var questionsPerPlayer: Int

    static let defaultHotSeat = FriendGameSetup(
        style: .hotSeat,
        playerNames: ["Player 1", "Player 2"],
        questionsPerPlayer: 5
    )

    var totalQuestions: Int {
        playerNames.count * questionsPerPlayer
    }
}

struct FriendGameResult: Hashable, Codable {
    var playerNames: [String]
    var scores: [Int]
    var winnerNames: [String]
    var isTournament: Bool
    var isTie: Bool
}

enum DifficultyFilter: String, Codable, Hashable, CaseIterable {
    case mixed = "Mixed"
    case easy = "Easy Only"
    case medium = "Medium Only"
    case hard = "Hard Only"

    func matches(_ difficulty: Difficulty) -> Bool {
        switch self {
        case .mixed: return true
        case .easy: return difficulty == .easy
        case .medium: return difficulty == .medium
        case .hard: return difficulty == .hard
        }
    }
}
