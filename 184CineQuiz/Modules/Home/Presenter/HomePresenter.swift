import Foundation

@Observable
final class HomePresenter {
    private let interactor: HomeInteractorProtocol
    private let router: HomeRouterProtocol

    var stats: HomeStats = HomeStats(
        totalGames: 0, bestScore: 0, bestScoreTotal: 0,
        favoriteCategory: nil, myQuestionsCount: 0,
        dailyStreak: 0, favoritesCount: 0, mistakesCount: 0
    )
    var showQuickGameSheet = false
    var alertMessage = ""

    init(interactor: HomeInteractorProtocol, router: HomeRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() { refreshStats() }
    func refreshStats() { stats = interactor.loadStats() }

    func didTapDailyQuiz() {
        startQuiz(interactor.getDailyQuestions(), mode: .daily, emptyMessage: "No questions available.")
    }

    func didTapQuickGame() { showQuickGameSheet = true }

    func didTapQuickGameWithOptions(category: QuestionCategory?, difficulty: DifficultyFilter) {
        showQuickGameSheet = false
        let questions = interactor.getQuickQuestions(category: category, difficulty: difficulty)
        startQuiz(questions, mode: .quick(category: category, difficulty: difficulty), emptyMessage: "No questions found for these filters.")
    }

    func didTapMistakes() {
        startQuiz(interactor.getMistakeQuestions(), mode: .mistakesOnly, emptyMessage: "No mistakes to review yet. Play more quizzes!")
    }

    func didTapFavorites() {
        startQuiz(interactor.getFavoriteQuestions(), mode: .favorites, emptyMessage: "No favorites yet. Bookmark questions first!")
    }

    func didTapEmoji() {
        startQuiz(interactor.getEmojiQuestions(), mode: .emoji, emptyMessage: "No emoji questions available.")
    }

    func didTapSurvival() {
        startQuiz(interactor.getSurvivalQuestions(), mode: .survival, emptyMessage: "No questions available.")
    }

    func didTapFriendGame() { router.navigateToFriendSetup() }
    func didTapPacks() { router.navigateToPackPicker() }
    func didTapMyQuestions() { router.navigateToMyQuestions() }
    func didTapCollections() { router.navigateToCollections() }
    func didTapStatistics() { router.navigateToStatistics() }
    func didTapGameHistory() { router.navigateToGameHistory() }
    func didTapLeaderboard() { router.navigateToLeaderboard() }
    func didTapSettings() { router.navigateToSettings() }

    func startCollectionQuiz(id: UUID, name: String) {
        let questions = interactor.getCollectionQuestions(collectionID: id)
        startQuiz(questions, mode: .collection(id: id, name: name), emptyMessage: "This collection has no questions.")
    }

    func startPackQuiz(packID: String, name: String) {
        interactor.installPack(packID)
        let questions = interactor.getPackQuestions(packID: packID)
        startQuiz(questions, mode: .pack(id: packID, name: name), emptyMessage: "Pack is empty.")
    }

    private func startQuiz(_ questions: [Question], mode: QuizMode, emptyMessage: String) {
        guard !questions.isEmpty else {
            alertMessage = emptyMessage
            return
        }
        router.navigateToQuiz(questions: questions, mode: mode)
    }
}
