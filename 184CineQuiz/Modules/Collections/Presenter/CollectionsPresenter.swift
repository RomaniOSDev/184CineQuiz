import Foundation

protocol CollectionsInteractorProtocol {
    func loadCollections() -> [QuestionCollection]
    func loadUserQuestions() -> [Question]
    func saveCollection(_ collection: QuestionCollection)
    func deleteCollection(id: UUID)
}

final class CollectionsInteractor: CollectionsInteractorProtocol {
    private let collectionsRepository = CollectionsRepository()
    private let questionRepository = QuestionRepository()

    func loadCollections() -> [QuestionCollection] { collectionsRepository.allCollections() }
    func loadUserQuestions() -> [Question] { questionRepository.userQuestions() }
    func saveCollection(_ collection: QuestionCollection) { collectionsRepository.save(collection) }
    func deleteCollection(id: UUID) { collectionsRepository.delete(id: id) }
}

@Observable
final class CollectionsPresenter {
    private let interactor: CollectionsInteractorProtocol
    private let router: CollectionsRouterProtocol
    var collections: [QuestionCollection] = []
    var userQuestions: [Question] = []
    var showEditor = false
    var editingCollection: QuestionCollection?
    var editorName = ""
    var selectedQuestionIDs: Set<UUID> = []

    init(interactor: CollectionsInteractorProtocol, router: CollectionsRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() { reload() }

    func reload() {
        collections = interactor.loadCollections()
        userQuestions = interactor.loadUserQuestions()
    }

    func didTapAdd() {
        editingCollection = nil
        editorName = ""
        selectedQuestionIDs = []
        showEditor = true
    }

    func didTapEdit(_ collection: QuestionCollection) {
        editingCollection = collection
        editorName = collection.name
        selectedQuestionIDs = Set(collection.questionIDs)
        showEditor = true
    }

    func didTapDelete(_ id: UUID) {
        interactor.deleteCollection(id: id)
        reload()
    }

    func didTapPlay(_ collection: QuestionCollection) {
        router.startQuiz(collection: collection)
    }

    func saveEditor() {
        let name = editorName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty, !selectedQuestionIDs.isEmpty else { return }
        let collection = QuestionCollection(
            id: editingCollection?.id ?? UUID(),
            name: name,
            questionIDs: Array(selectedQuestionIDs),
            createdAt: editingCollection?.createdAt ?? Date()
        )
        interactor.saveCollection(collection)
        showEditor = false
        reload()
    }

    func toggleQuestion(_ id: UUID) {
        if selectedQuestionIDs.contains(id) { selectedQuestionIDs.remove(id) }
        else { selectedQuestionIDs.insert(id) }
    }
}

protocol CollectionsRouterProtocol {
    func startQuiz(collection: QuestionCollection)
}

final class CollectionsRouter: CollectionsRouterProtocol {
    private let appRouter: AppRouter
    init(appRouter: AppRouter) { self.appRouter = appRouter }
    func startQuiz(collection: QuestionCollection) {
        appRouter.homePresenter?.startCollectionQuiz(id: collection.id, name: collection.name)
    }
}

enum CollectionsModuleBuilder {
    static func build(appRouter: AppRouter) -> CollectionsPresenter {
        CollectionsPresenter(interactor: CollectionsInteractor(), router: CollectionsRouter(appRouter: appRouter))
    }
}
