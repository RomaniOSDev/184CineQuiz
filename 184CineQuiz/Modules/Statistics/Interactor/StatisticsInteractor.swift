import Foundation

protocol StatisticsInteractorProtocol {
    func loadAllStats() -> Stats
    func getAchievements() -> [Achievement]
    func getCategoryStats() -> [CategoryStat]
    func getDailyGames() -> [Date: Int]
}

final class StatisticsInteractor: StatisticsInteractorProtocol {
    private let statisticsRepository: StatisticsRepository
    private let questionRepository: QuestionRepository

    init(
        statisticsRepository: StatisticsRepository = StatisticsRepository(),
        questionRepository: QuestionRepository = QuestionRepository()
    ) {
        self.statisticsRepository = statisticsRepository
        self.questionRepository = questionRepository
    }

    func loadAllStats() -> Stats {
        statisticsRepository.fullStats()
    }

    func getAchievements() -> [Achievement] {
        statisticsRepository.achievements(userQuestionsCount: questionRepository.userQuestions().count)
    }

    func getCategoryStats() -> [CategoryStat] {
        statisticsRepository.categoryStats()
    }

    func getDailyGames() -> [Date: Int] {
        statisticsRepository.dailyGames()
    }
}
