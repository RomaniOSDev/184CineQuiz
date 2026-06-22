import Foundation

@Observable
final class MyQuestionsPresenter {
    private let interactor: MyQuestionsInteractorProtocol
    private let router: MyQuestionsRouterProtocol

    var questions: [Question] = []
    var searchText = ""
    var selectedCategory: QuestionCategory?
    var showOnlyMine = true

    init(interactor: MyQuestionsInteractorProtocol, router: MyQuestionsRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() {
        reload()
    }

    func reload() {
        questions = interactor.filterQuestions(
            onlyMine: showOnlyMine,
            category: selectedCategory,
            searchText: searchText
        )
    }

    func didSelectQuestion(_ question: Question) {
        router.navigateToEditQuestion(question)
    }

    func didTapDelete(_ id: UUID) {
        interactor.deleteQuestion(id: id)
        reload()
    }

    func didTapAdd() {
        router.navigateToCreateQuestion()
    }

    func filterQuestions(by category: QuestionCategory?) {
        selectedCategory = category
        reload()
    }

    func didTapToggleFavorite(_ question: Question) {
        interactor.toggleFavorite(id: question.id)
        reload()
    }

    func isFavorite(_ id: UUID) -> Bool {
        interactor.isFavorite(id: id)
    }
}
