import Foundation

protocol MyQuestionsRouterProtocol {
    func navigateToEditQuestion(_ question: Question)
    func navigateToCreateQuestion()
}

final class MyQuestionsRouter: MyQuestionsRouterProtocol {
    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func navigateToEditQuestion(_ question: Question) {
        appRouter.navigateToEditQuestion(question)
    }

    func navigateToCreateQuestion() {
        appRouter.navigateToCreateQuestion()
    }
}

enum MyQuestionsModuleBuilder {
    static func build(appRouter: AppRouter) -> MyQuestionsPresenter {
        let interactor = MyQuestionsInteractor()
        let router = MyQuestionsRouter(appRouter: appRouter)
        let presenter = MyQuestionsPresenter(interactor: interactor, router: router)
        presenter.viewDidLoad()
        return presenter
    }
}
