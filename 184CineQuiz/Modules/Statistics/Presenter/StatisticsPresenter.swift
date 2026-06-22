import Foundation

@Observable
final class StatisticsPresenter {
    private let interactor: StatisticsInteractorProtocol

    var stats = Stats(totalGames: 0, totalQuestions: 0, averageScore: 0, bestScore: 0)
    var achievements: [Achievement] = []
    var categoryStats: [CategoryStat] = []
    var dailyGames: [(date: Date, count: Int)] = []

    init(interactor: StatisticsInteractorProtocol) {
        self.interactor = interactor
    }

    func viewDidLoad() {
        updateUI()
    }

    func updateUI() {
        stats = interactor.loadAllStats()
        achievements = interactor.getAchievements()
        categoryStats = Array(interactor.getCategoryStats().prefix(3))
        dailyGames = interactor.getDailyGames()
            .map { ($0.key, $0.value) }
            .sorted { $0.date < $1.date }
    }
}
