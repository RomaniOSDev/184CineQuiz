import Foundation

protocol MyQuestionsInteractorProtocol {
    func loadMyQuestions() -> [Question]
    func loadAllQuestions() -> [Question]
    func deleteQuestion(id: UUID)
    func filterQuestions(onlyMine: Bool, category: QuestionCategory?, searchText: String) -> [Question]
    func toggleFavorite(id: UUID) -> Bool
    func isFavorite(id: UUID) -> Bool
}

final class MyQuestionsInteractor: MyQuestionsInteractorProtocol {
    private let repository: QuestionRepository

    init(repository: QuestionRepository = QuestionRepository()) {
        self.repository = repository
    }

    func loadMyQuestions() -> [Question] {
        repository.userQuestions().sorted { $0.createdAt > $1.createdAt }
    }

    func loadAllQuestions() -> [Question] {
        repository.allQuestions().sorted { $0.question < $1.question }
    }

    func deleteQuestion(id: UUID) {
        repository.deleteQuestion(id: id)
    }

    func filterQuestions(onlyMine: Bool, category: QuestionCategory?, searchText: String) -> [Question] {
        var questions = onlyMine ? loadMyQuestions() : loadAllQuestions()
        if let category {
            questions = questions.filter { $0.category == category }
        }
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if !query.isEmpty {
            questions = questions.filter { $0.question.lowercased().contains(query) }
        }
        return questions
    }

    func toggleFavorite(id: UUID) -> Bool {
        repository.toggleFavorite(id: id)
    }

    func isFavorite(id: UUID) -> Bool {
        repository.isFavorite(id: id)
    }
}
