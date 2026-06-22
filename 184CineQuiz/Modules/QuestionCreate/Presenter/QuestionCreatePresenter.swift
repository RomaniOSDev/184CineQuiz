import Foundation

@Observable
final class QuestionCreatePresenter {
    private let interactor: QuestionCreateInteractorProtocol
    private let router: QuestionCreateRouterProtocol

    var formData = QuestionData()
    var errorMessage = ""
    private let editingQuestion: Question?

    var isSaveEnabled: Bool {
        if case .valid = interactor.validateQuestion(data: formData, existingId: editingQuestion?.id) {
            return true
        }
        return false
    }

    init(
        interactor: QuestionCreateInteractorProtocol,
        router: QuestionCreateRouterProtocol,
        editingQuestion: Question?
    ) {
        self.interactor = interactor
        self.router = router
        self.editingQuestion = editingQuestion
        if let editingQuestion {
            formData = QuestionData(
                question: editingQuestion.question,
                options: editingQuestion.options,
                correctOptionIndex: editingQuestion.correctOptionIndex,
                category: editingQuestion.category,
                hint: editingQuestion.hint ?? "",
                difficulty: editingQuestion.difficulty
            )
        }
    }

    var isEditing: Bool { editingQuestion != nil }

    func didTapSave() {
        let validation = interactor.validateQuestion(data: formData, existingId: editingQuestion?.id)
        guard case .valid = validation else {
            if case .invalid(let message) = validation {
                errorMessage = message
            }
            return
        }

        let question = Question(
            id: editingQuestion?.id ?? UUID(),
            question: formData.question.trimmingCharacters(in: .whitespacesAndNewlines),
            options: formData.options.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) },
            correctOptionIndex: formData.correctOptionIndex,
            category: formData.category,
            hint: formData.hint.isEmpty ? nil : formData.hint,
            difficulty: formData.difficulty,
            createdAt: editingQuestion?.createdAt ?? Date(),
            createdByUser: true
        )
        interactor.saveQuestion(question)
        router.dismiss()
    }

    func didTapCancel() {
        router.dismiss()
    }
}
