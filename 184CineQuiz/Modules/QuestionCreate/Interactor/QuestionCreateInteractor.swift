import Foundation

protocol QuestionCreateInteractorProtocol {
    func saveQuestion(_ question: Question)
    func validateQuestion(data: QuestionData, existingId: UUID?) -> ValidationResult
}

final class QuestionCreateInteractor: QuestionCreateInteractorProtocol {
    private let repository: QuestionRepository

    init(repository: QuestionRepository = QuestionRepository()) {
        self.repository = repository
    }

    func saveQuestion(_ question: Question) {
        repository.saveQuestion(question)
    }

    func validateQuestion(data: QuestionData, existingId: UUID?) -> ValidationResult {
        let trimmedQuestion = data.question.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmedQuestion.count <= 10 {
            return .invalid(message: "Question must be longer than 10 characters.")
        }
        let trimmedOptions = data.options.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
        if trimmedOptions.contains(where: { $0.isEmpty }) {
            return .invalid(message: "All answer options are required.")
        }
        if data.correctOptionIndex < 0 || data.correctOptionIndex > 3 {
            return .invalid(message: "Please select the correct answer.")
        }
        return .valid
    }
}
