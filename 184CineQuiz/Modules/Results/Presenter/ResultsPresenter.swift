import Foundation

@Observable
final class ResultsPresenter {
    private let interactor: ResultsInteractorProtocol
    private let router: ResultsRouterProtocol
    private let questionRepository: QuestionRepository

    let result: QuizResultData

    var score = 0
    var total = 0
    var percentage: Double = 0
    var questionResults: [(question: Question, isCorrect: Bool)] = []
    var bestCategory: QuestionCategory?
    var worstCategory: QuestionCategory?
    var expandedQuestionIDs: Set<UUID> = []
    var playerName = ""
    var showLeaderboardPrompt = false
    var leaderboardSaved = false

    init(
        interactor: ResultsInteractorProtocol,
        router: ResultsRouterProtocol,
        questionRepository: QuestionRepository = QuestionRepository(),
        result: QuizResultData
    ) {
        self.interactor = interactor
        self.router = router
        self.questionRepository = questionRepository
        self.result = result
    }

    func viewDidLoad() {
        let details = interactor.getResultDetails(from: result)
        score = details.score
        total = details.total
        percentage = details.percentage
        questionResults = interactor.getQuestionResults(from: result)
        let categories = interactor.bestAndWorstCategories(from: result)
        bestCategory = categories.best
        worstCategory = categories.worst
        showLeaderboardPrompt = percentage > 0.7 || (result.survivalStreak ?? 0) >= 5
    }

    var isFriendGame: Bool { result.friendResult != nil }

    var scoreColorName: String {
        if percentage > 0.5 { return "success" }
        if percentage == 0.5 { return "accent" }
        return "error"
    }

    var averageTimePerQuestion: String {
        guard total > 0 else { return "—" }
        let avg = result.duration / Double(total)
        return String(format: "%.1fs", avg)
    }

    func toggleExpanded(_ id: UUID) {
        if expandedQuestionIDs.contains(id) {
            expandedQuestionIDs.remove(id)
        } else {
            expandedQuestionIDs.insert(id)
        }
    }

    func didTapPlayAgain() {
        router.navigateToQuiz(mode: result.mode, repository: questionRepository)
    }

    func didTapHome() {
        router.navigateToHome()
    }

    func didTapSaveLeaderboard() {
        let name = playerName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty else { return }
        interactor.saveLeaderboardEntry(
            name: name, score: score, total: total,
            modeLabel: result.mode.displayTitle
        )
        leaderboardSaved = true
        showLeaderboardPrompt = false
    }
}
