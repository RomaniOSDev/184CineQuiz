import Foundation

struct Question: Identifiable, Codable, Hashable {
    let id: UUID
    var question: String
    var options: [String]
    var correctOptionIndex: Int
    var category: QuestionCategory
    var hint: String?
    var difficulty: Difficulty
    var createdAt: Date
    var createdByUser: Bool

    init(
        id: UUID = UUID(),
        question: String,
        options: [String],
        correctOptionIndex: Int,
        category: QuestionCategory,
        hint: String? = nil,
        difficulty: Difficulty,
        createdAt: Date = Date(),
        createdByUser: Bool = false
    ) {
        self.id = id
        self.question = question
        self.options = options
        self.correctOptionIndex = correctOptionIndex
        self.category = category
        self.hint = hint
        self.difficulty = difficulty
        self.createdAt = createdAt
        self.createdByUser = createdByUser
    }
}

enum QuestionCategory: String, CaseIterable, Codable, Hashable {
    case actors = "Actors"
    case plot = "Plot"
    case quotes = "Quotes"
    case year = "Release Year"
    case directors = "Directors"
    case characters = "Characters"
    case emoji = "Guess by Emoji"

    var icon: String {
        switch self {
        case .actors: return "person.fill"
        case .plot: return "book.fill"
        case .quotes: return "quote.bubble.fill"
        case .year: return "calendar"
        case .directors: return "video.fill"
        case .characters: return "theatermasks.fill"
        case .emoji: return "face.smiling"
        }
    }
}

enum Difficulty: String, CaseIterable, Codable, Hashable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var starCount: Int {
        switch self {
        case .easy: return 1
        case .medium: return 2
        case .hard: return 3
        }
    }
}
