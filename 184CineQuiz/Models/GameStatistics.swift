import Foundation

struct GameStatistics: Codable {
    var totalGames: Int
    var totalQuestionsAnswered: Int
    var totalCorrectAnswers: Int
    var bestScore: Int
    var bestScoreTotal: Int
    var favoriteCategory: QuestionCategory?
    var categoryCorrect: [String: Int]
    var categoryTotal: [String: Int]
    var gamesByDate: [String: Int]
    var emojiCorrectCount: Int
    var hasCompletedFirstQuiz: Bool
    var hasAchieved80Percent: Bool
    var dailyStreak: Int = 0
    var lastDailyDate: String? = nil
    var bestSurvivalStreak: Int = 0
    var consecutiveGames: Int = 0
    var hasWonFriendGame: Bool = false
    var actorsPerfectGame: Bool = false
    var wrongQuestionIDs: [UUID] = []
    var favoriteQuestionIDs: [UUID] = []

    static let empty = GameStatistics(
        totalGames: 0,
        totalQuestionsAnswered: 0,
        totalCorrectAnswers: 0,
        bestScore: 0,
        bestScoreTotal: 0,
        favoriteCategory: nil,
        categoryCorrect: [:],
        categoryTotal: [:],
        gamesByDate: [:],
        emojiCorrectCount: 0,
        hasCompletedFirstQuiz: false,
        hasAchieved80Percent: false,
        dailyStreak: 0,
        lastDailyDate: nil,
        bestSurvivalStreak: 0,
        consecutiveGames: 0,
        hasWonFriendGame: false,
        actorsPerfectGame: false,
        wrongQuestionIDs: [],
        favoriteQuestionIDs: []
    )
}

struct Achievement: Identifiable, Hashable {
    let id: String
    let icon: String
    let title: String
    let description: String
    let isUnlocked: Bool
}

struct CategoryStat: Identifiable, Hashable {
    let id: String
    let category: QuestionCategory
    let correctCount: Int
    let totalCount: Int

    var percentage: Double {
        guard totalCount > 0 else { return 0 }
        return Double(correctCount) / Double(totalCount) * 100
    }
}

struct HomeStats {
    let totalGames: Int
    let bestScore: Int
    let bestScoreTotal: Int
    let favoriteCategory: QuestionCategory?
    let myQuestionsCount: Int
    let dailyStreak: Int
    let favoritesCount: Int
    let mistakesCount: Int
}

struct Stats: Hashable {
    let totalGames: Int
    let totalQuestions: Int
    let averageScore: Double
    let bestScore: Int
}

struct QuizResultData: Hashable, Codable {
    let questions: [Question]
    let answerResults: [Bool]
    let score: Int
    let total: Int
    let mode: QuizMode
    let duration: TimeInterval
    let startDate: Date
    var friendResult: FriendGameResult?
    var survivalStreak: Int?
}

struct QuestionData: Hashable, Equatable {
    var question: String = ""
    var options: [String] = ["", "", "", ""]
    var correctOptionIndex: Int = 0
    var category: QuestionCategory = .plot
    var hint: String = ""
    var difficulty: Difficulty = .easy
}

enum ValidationResult: Hashable {
    case valid
    case invalid(message: String)
}
