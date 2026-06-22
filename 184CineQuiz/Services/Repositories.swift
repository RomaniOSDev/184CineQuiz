import Foundation

final class QuestionRepository {
    private let storage: StorageServiceProtocol

    init(storage: StorageServiceProtocol = UserDefaultsStorageService()) {
        self.storage = storage
        seedIfNeeded()
    }

    func allQuestions() -> [Question] {
        storage.load(forKey: StorageKey.questions)
    }

    func userQuestions() -> [Question] {
        allQuestions().filter(\.createdByUser)
    }

    func question(by id: UUID) -> Question? {
        allQuestions().first { $0.id == id }
    }

    func saveQuestion(_ question: Question) {
        var questions = allQuestions()
        if let index = questions.firstIndex(where: { $0.id == question.id }) {
            questions[index] = question
        } else {
            questions.append(question)
        }
        storage.save(questions, forKey: StorageKey.questions)
    }

    func deleteQuestion(id: UUID) {
        var questions = allQuestions()
        questions.removeAll { $0.id == id }
        storage.save(questions, forKey: StorageKey.questions)
    }

    func randomQuestions(
        for category: QuestionCategory?,
        difficulty: DifficultyFilter = .mixed,
        count: Int
    ) -> [Question] {
        var pool = allQuestions()
        if let category {
            pool = pool.filter { $0.category == category }
        }
        pool = pool.filter { difficulty.matches($0.difficulty) }
        return Array(pool.shuffled().prefix(count))
    }

    func dailyQuestions(count: Int = 5) -> [Question] {
        let all = allQuestions()
        guard !all.isEmpty else { return [] }
        let daySeed = Calendar.current.startOfDay(for: Date()).timeIntervalSince1970
        var generator = SeededRandomNumberGenerator(seed: UInt64(daySeed))
        return Array(all.shuffled(using: &generator).prefix(count))
    }

    func mistakeQuestions(count: Int = 10) -> [Question] {
        let stats: GameStatistics = storage.loadObject(forKey: StorageKey.statistics) ?? .empty
        let ids = Set(stats.wrongQuestionIDs)
        let pool = allQuestions().filter { ids.contains($0.id) }
        return Array(pool.shuffled().prefix(count))
    }

    func favoriteQuestions(count: Int = 10) -> [Question] {
        let stats: GameStatistics = storage.loadObject(forKey: StorageKey.statistics) ?? .empty
        let ids = Set(stats.favoriteQuestionIDs)
        let pool = allQuestions().filter { ids.contains($0.id) }
        return Array(pool.shuffled().prefix(count))
    }

    func emojiQuestions(count: Int = 10) -> [Question] {
        randomQuestions(for: .emoji, count: count)
    }

    func collectionQuestions(collectionID: UUID, count: Int = 10) -> [Question] {
        let collections: [QuestionCollection] = storage.load(forKey: StorageKey.collections)
        guard let collection = collections.first(where: { $0.id == collectionID }) else { return [] }
        let pool = collection.questionIDs.compactMap { question(by: $0) }
        return Array(pool.shuffled().prefix(count))
    }

    func packQuestions(packID: String, count: Int = 10) -> [Question] {
        let pack = QuestionPacksProvider.questions(for: packID)
        return Array(pack.shuffled().prefix(count))
    }

    func survivalQuestions(count: Int = 50) -> [Question] {
        randomQuestions(for: nil, count: count)
    }

    func friendQuestions(setup: FriendGameSetup) -> [Question] {
        randomQuestions(for: nil, count: setup.totalQuestions)
    }

    func toggleFavorite(id: UUID) -> Bool {
        var stats: GameStatistics = storage.loadObject(forKey: StorageKey.statistics) ?? .empty
        if let index = stats.favoriteQuestionIDs.firstIndex(of: id) {
            stats.favoriteQuestionIDs.remove(at: index)
            saveStats(stats)
            return false
        }
        stats.favoriteQuestionIDs.append(id)
        saveStats(stats)
        return true
    }

    func isFavorite(id: UUID) -> Bool {
        let stats: GameStatistics = storage.loadObject(forKey: StorageKey.statistics) ?? .empty
        return stats.favoriteQuestionIDs.contains(id)
    }

    private func saveStats(_ stats: GameStatistics) {
        storage.saveObject(stats, forKey: StorageKey.statistics)
    }

    private func seedIfNeeded() {
        guard !storage.loadBool(forKey: StorageKey.didSeedQuestions) else { return }
        storage.save(SampleQuestionsProvider.questions, forKey: StorageKey.questions)
        storage.saveBool(true, forKey: StorageKey.didSeedQuestions)
    }
}

final class StatisticsRepository {
    private let storage: StorageServiceProtocol
    private let historyRepository: GameHistoryRepository

    init(
        storage: StorageServiceProtocol = UserDefaultsStorageService(),
        historyRepository: GameHistoryRepository = GameHistoryRepository()
    ) {
        self.storage = storage
        self.historyRepository = historyRepository
    }

    func load() -> GameStatistics {
        storage.loadObject(forKey: StorageKey.statistics) ?? .empty
    }

    func save(_ stats: GameStatistics) {
        storage.saveObject(stats, forKey: StorageKey.statistics)
    }

    func recordGameResult(
        result: QuizResultData
    ) {
        let questions = result.questions
        let answerResults = result.answerResults
        let score = result.score

        var stats = load()
        stats.totalGames += 1
        stats.consecutiveGames += 1
        stats.totalQuestionsAnswered += questions.count
        stats.totalCorrectAnswers += score

        if score > stats.bestScore || (score == stats.bestScore && questions.count > stats.bestScoreTotal) {
            stats.bestScore = score
            stats.bestScoreTotal = questions.count
        }

        let percentage = questions.isEmpty ? 0 : Double(score) / Double(questions.count)
        if percentage >= 0.8 { stats.hasAchieved80Percent = true }
        if !stats.hasCompletedFirstQuiz { stats.hasCompletedFirstQuiz = true }

        if case .daily = result.mode {
            updateDailyStreak(&stats)
        }

        if case .survival = result.mode, let streak = result.survivalStreak {
            stats.bestSurvivalStreak = max(stats.bestSurvivalStreak, streak)
        }

        if let friendResult = result.friendResult, !friendResult.winnerNames.isEmpty {
            stats.hasWonFriendGame = true
        }

        let actorsOnly = !questions.isEmpty && questions.allSatisfy { $0.category == .actors }
        if actorsOnly && score == questions.count && questions.count >= 5 {
            stats.actorsPerfectGame = true
        }

        let dateKey = Date().dayKey
        stats.gamesByDate[dateKey, default: 0] += 1

        for (question, isCorrect) in zip(questions, answerResults) {
            let key = question.category.rawValue
            stats.categoryTotal[key, default: 0] += 1
            if isCorrect {
                stats.categoryCorrect[key, default: 0] += 1
                if question.category == .emoji {
                    stats.emojiCorrectCount += 1
                }
                stats.wrongQuestionIDs.removeAll { $0 == question.id }
            } else {
                if !stats.wrongQuestionIDs.contains(question.id) {
                    stats.wrongQuestionIDs.append(question.id)
                }
            }
        }

        stats.favoriteCategory = favoriteCategory(from: stats)
        save(stats)

        let record = GameSessionRecord(
            modeTitle: result.mode.displayTitle,
            score: score,
            total: questions.count,
            duration: result.duration,
            questionIDs: questions.map(\.id),
            answerResults: answerResults
        )
        historyRepository.saveRecord(record)
    }

    private func updateDailyStreak(_ stats: inout GameStatistics) {
        let today = Date().dayKey
        if stats.lastDailyDate == today { return }

        if let last = stats.lastDailyDate {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            if let lastDate = formatter.date(from: last),
               let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date().startOfDay),
               Calendar.current.isDate(lastDate, inSameDayAs: yesterday) {
                stats.dailyStreak += 1
            } else {
                stats.dailyStreak = 1
            }
        } else {
            stats.dailyStreak = 1
        }
        stats.lastDailyDate = today
    }

    func homeStats(myQuestionsCount: Int) -> HomeStats {
        let stats = load()
        return HomeStats(
            totalGames: stats.totalGames,
            bestScore: stats.bestScore,
            bestScoreTotal: stats.bestScoreTotal,
            favoriteCategory: stats.favoriteCategory,
            myQuestionsCount: myQuestionsCount,
            dailyStreak: stats.dailyStreak,
            favoritesCount: stats.favoriteQuestionIDs.count,
            mistakesCount: stats.wrongQuestionIDs.count
        )
    }

    func fullStats() -> Stats {
        let stats = load()
        let average = stats.totalGames > 0
            ? Double(stats.totalCorrectAnswers) / Double(max(stats.totalQuestionsAnswered, 1)) * 100
            : 0
        return Stats(
            totalGames: stats.totalGames,
            totalQuestions: stats.totalQuestionsAnswered,
            averageScore: average,
            bestScore: stats.bestScore
        )
    }

    func categoryStats() -> [CategoryStat] {
        let stats = load()
        return QuestionCategory.allCases.compactMap { category in
            let key = category.rawValue
            let total = stats.categoryTotal[key, default: 0]
            guard total > 0 else { return nil }
            return CategoryStat(
                id: key,
                category: category,
                correctCount: stats.categoryCorrect[key, default: 0],
                totalCount: total
            )
        }
        .sorted { $0.percentage > $1.percentage }
    }

    func dailyGames() -> [Date: Int] {
        let stats = load()
        var result: [Date: Int] = [:]
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        for (key, value) in stats.gamesByDate {
            if let date = formatter.date(from: key) {
                result[date] = value
            }
        }
        return result
    }

    func achievements(userQuestionsCount: Int) -> [Achievement] {
        let stats = load()
        return [
            Achievement(id: "first_quiz", icon: "🏅", title: "First Quiz", description: "Complete your first game", isUnlocked: stats.hasCompletedFirstQuiz),
            Achievement(id: "accuracy_80", icon: "🎯", title: "80% Accuracy", description: "Score above 80% in a single game", isUnlocked: stats.hasAchieved80Percent),
            Achievement(id: "scholar", icon: "📚", title: "Scholar", description: "Answer 50+ questions correctly in total", isUnlocked: stats.totalCorrectAnswers >= 50),
            Achievement(id: "creator", icon: "🧠", title: "Creator", description: "Create 5 or more questions", isUnlocked: userQuestionsCount >= 5),
            Achievement(id: "creator_pro", icon: "✍️", title: "Pro Creator", description: "Create 20 or more questions", isUnlocked: userQuestionsCount >= 20),
            Achievement(id: "emoji_expert", icon: "🎪", title: "Emoji Expert", description: "Answer 5 emoji questions correctly", isUnlocked: stats.emojiCorrectCount >= 5),
            Achievement(id: "streak_7", icon: "🔥", title: "7-Day Streak", description: "Complete daily quiz 7 days in a row", isUnlocked: stats.dailyStreak >= 7),
            Achievement(id: "games_10", icon: "🎬", title: "Movie Buff", description: "Play 10 games in a row", isUnlocked: stats.consecutiveGames >= 10),
            Achievement(id: "actors_100", icon: "⭐", title: "Actors Master", description: "100% in an Actors-only game (5+ questions)", isUnlocked: stats.actorsPerfectGame),
            Achievement(id: "friend_win", icon: "🤝", title: "Friend Champion", description: "Win a friend mode game", isUnlocked: stats.hasWonFriendGame),
            Achievement(id: "survival_10", icon: "💀", title: "Survivor", description: "Answer 10+ questions in Survival mode", isUnlocked: stats.bestSurvivalStreak >= 10)
        ]
    }

    private func favoriteCategory(from stats: GameStatistics) -> QuestionCategory? {
        let ranked = QuestionCategory.allCases.compactMap { category -> (QuestionCategory, Int)? in
            let count = stats.categoryTotal[category.rawValue, default: 0]
            return count > 0 ? (category, count) : nil
        }
        return ranked.max(by: { $0.1 < $1.1 })?.0
    }
}

final class LeaderboardRepository {
    private let storage: StorageServiceProtocol

    init(storage: StorageServiceProtocol = UserDefaultsStorageService()) {
        self.storage = storage
    }

    func allEntries() -> [LeaderboardEntry] {
        storage.load(forKey: StorageKey.leaderboard)
            .sorted { lhs, rhs in
                if lhs.score != rhs.score { return lhs.score > rhs.score }
                return lhs.date > rhs.date
            }
    }

    func saveEntry(_ entry: LeaderboardEntry) {
        storage.append(entry, forKey: StorageKey.leaderboard)
    }
}

struct SeededRandomNumberGenerator: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1
        return state
    }
}

private extension Date {
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
}
