import Foundation

struct QuizSession: Identifiable, Codable {
    let id: UUID
    var questions: [Question]
    var currentQuestionIndex: Int
    var score: Int
    var totalQuestions: Int
    var startDate: Date
    var endDate: Date?
    var isComplete: Bool
    var mode: QuizModeType
    var answerResults: [Bool]

    init(
        id: UUID = UUID(),
        questions: [Question],
        currentQuestionIndex: Int = 0,
        score: Int = 0,
        startDate: Date = Date(),
        endDate: Date? = nil,
        isComplete: Bool = false,
        mode: QuizModeType = .daily,
        answerResults: [Bool] = []
    ) {
        self.id = id
        self.questions = questions
        self.currentQuestionIndex = currentQuestionIndex
        self.score = score
        self.totalQuestions = questions.count
        self.startDate = startDate
        self.endDate = endDate
        self.isComplete = isComplete
        self.mode = mode
        self.answerResults = answerResults
    }
}

enum QuizModeType: String, Codable, Hashable {
    case daily
    case quick
    case friend
    case mistakesOnly
    case favorites
    case survival
    case emoji
    case pack
    case collection
}

enum QuizMode: Hashable, Codable {
    case daily
    case quick(category: QuestionCategory?, difficulty: DifficultyFilter)
    case friend(setup: FriendGameSetup)
    case mistakesOnly
    case favorites
    case survival
    case emoji
    case pack(id: String, name: String)
    case collection(id: UUID, name: String)

    var type: QuizModeType {
        switch self {
        case .daily: return .daily
        case .quick: return .quick
        case .friend: return .friend
        case .mistakesOnly: return .mistakesOnly
        case .favorites: return .favorites
        case .survival: return .survival
        case .emoji: return .emoji
        case .pack: return .pack
        case .collection: return .collection
        }
    }

    var category: QuestionCategory? {
        if case .quick(let category, _) = self { return category }
        if case .emoji = self { return .emoji }
        return nil
    }

    var displayTitle: String {
        switch self {
        case .daily: return "Daily Quiz"
        case .quick(let category, let difficulty):
            let cat = category?.rawValue ?? "All Categories"
            return "Quick Game · \(cat) · \(difficulty.rawValue)"
        case .friend(let setup):
            return setup.style == .tournament ? "Tournament" : "Hot Seat"
        case .mistakesOnly: return "Review Mistakes"
        case .favorites: return "Favorites Quiz"
        case .survival: return "Survival Mode"
        case .emoji: return "Guess by Emoji"
        case .pack(_, let name): return "Pack: \(name)"
        case .collection(_, let name): return "Collection: \(name)"
        }
    }
}
