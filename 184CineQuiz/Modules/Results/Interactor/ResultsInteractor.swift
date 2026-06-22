import Foundation

protocol ResultsInteractorProtocol {
    func getResultDetails(from result: QuizResultData) -> (score: Int, total: Int, percentage: Double)
    func getQuestionResults(from result: QuizResultData) -> [(question: Question, isCorrect: Bool)]
    func saveLeaderboardEntry(name: String, score: Int, total: Int, modeLabel: String)
    func bestAndWorstCategories(from result: QuizResultData) -> (best: QuestionCategory?, worst: QuestionCategory?)
}

final class ResultsInteractor: ResultsInteractorProtocol {
    private let leaderboardRepository: LeaderboardRepository

    init(leaderboardRepository: LeaderboardRepository = LeaderboardRepository()) {
        self.leaderboardRepository = leaderboardRepository
    }

    func getResultDetails(from result: QuizResultData) -> (score: Int, total: Int, percentage: Double) {
        let percentage = result.total > 0 ? Double(result.score) / Double(result.total) : 0
        return (result.score, result.total, percentage)
    }

    func getQuestionResults(from result: QuizResultData) -> [(question: Question, isCorrect: Bool)] {
        zip(result.questions, result.answerResults).map { ($0.0, $0.1) }
    }

    func saveLeaderboardEntry(name: String, score: Int, total: Int, modeLabel: String) {
        let entry = LeaderboardEntry(
            playerName: name.trimmingCharacters(in: .whitespacesAndNewlines),
            score: score,
            questionsCount: total,
            modeLabel: modeLabel
        )
        leaderboardRepository.saveEntry(entry)
    }

    func bestAndWorstCategories(from result: QuizResultData) -> (best: QuestionCategory?, worst: QuestionCategory?) {
        var categoryStats: [QuestionCategory: (correct: Int, total: Int)] = [:]
        for (question, isCorrect) in zip(result.questions, result.answerResults) {
            var stat = categoryStats[question.category, default: (0, 0)]
            stat.total += 1
            if isCorrect { stat.correct += 1 }
            categoryStats[question.category] = stat
        }
        let ranked = categoryStats.map { ($0.key, Double($0.value.correct) / Double($0.value.total)) }
        let best = ranked.max(by: { $0.1 < $1.1 })?.0
        let worst = ranked.min(by: { $0.1 < $1.1 })?.0
        return (best, worst)
    }
}
