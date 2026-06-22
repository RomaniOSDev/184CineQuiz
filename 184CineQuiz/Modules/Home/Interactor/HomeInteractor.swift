import Foundation

protocol HomeInteractorProtocol {
    func loadStats() -> HomeStats
    func getDailyQuestions() -> [Question]
    func getQuickQuestions(category: QuestionCategory?, difficulty: DifficultyFilter) -> [Question]
    func getMistakeQuestions() -> [Question]
    func getFavoriteQuestions() -> [Question]
    func getEmojiQuestions() -> [Question]
    func getSurvivalQuestions() -> [Question]
    func getPackQuestions(packID: String) -> [Question]
    func getCollectionQuestions(collectionID: UUID) -> [Question]
    func installPack(_ packID: String)
}

final class HomeInteractor: HomeInteractorProtocol {
    private let questionRepository: QuestionRepository
    private let statisticsRepository: StatisticsRepository

    init(
        questionRepository: QuestionRepository = QuestionRepository(),
        statisticsRepository: StatisticsRepository = StatisticsRepository()
    ) {
        self.questionRepository = questionRepository
        self.statisticsRepository = statisticsRepository
    }

    func loadStats() -> HomeStats {
        statisticsRepository.homeStats(myQuestionsCount: questionRepository.userQuestions().count)
    }

    func getDailyQuestions() -> [Question] {
        questionRepository.dailyQuestions(count: 5)
    }

    func getQuickQuestions(category: QuestionCategory?, difficulty: DifficultyFilter) -> [Question] {
        questionRepository.randomQuestions(for: category, difficulty: difficulty, count: 10)
    }

    func getMistakeQuestions() -> [Question] {
        questionRepository.mistakeQuestions(count: 10)
    }

    func getFavoriteQuestions() -> [Question] {
        questionRepository.favoriteQuestions(count: 10)
    }

    func getEmojiQuestions() -> [Question] {
        questionRepository.emojiQuestions(count: 10)
    }

    func getSurvivalQuestions() -> [Question] {
        questionRepository.survivalQuestions(count: 50)
    }

    func getPackQuestions(packID: String) -> [Question] {
        questionRepository.packQuestions(packID: packID, count: 10)
    }

    func getCollectionQuestions(collectionID: UUID) -> [Question] {
        questionRepository.collectionQuestions(collectionID: collectionID, count: 10)
    }

    func installPack(_ packID: String) {
        QuestionPacksProvider.installPack(packID, repository: questionRepository)
    }
}
