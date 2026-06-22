import Foundation

enum QuizQuestionProvider {
    static func questions(for mode: QuizMode, repository: QuestionRepository) -> [Question] {
        switch mode {
        case .daily:
            return repository.dailyQuestions(count: 5)
        case .quick(let category, let difficulty):
            return repository.randomQuestions(for: category, difficulty: difficulty, count: 10)
        case .friend(let setup):
            return repository.friendQuestions(setup: setup)
        case .mistakesOnly:
            return repository.mistakeQuestions(count: 10)
        case .favorites:
            return repository.favoriteQuestions(count: 10)
        case .survival:
            return repository.survivalQuestions(count: 50)
        case .emoji:
            return repository.emojiQuestions(count: 10)
        case .pack(let id, _):
            return repository.packQuestions(packID: id, count: 10)
        case .collection(let id, _):
            return repository.collectionQuestions(collectionID: id, count: 10)
        }
    }
}
