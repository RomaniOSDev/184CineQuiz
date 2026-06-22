import Foundation

protocol QuestionCreateRouterProtocol {
    func dismiss()
}

final class QuestionCreateRouter: QuestionCreateRouterProtocol {
    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func dismiss() {
        appRouter.pop()
    }
}

enum QuestionCreateModuleBuilder {
    static func build(appRouter: AppRouter) -> QuestionCreatePresenter {
        let interactor = QuestionCreateInteractor()
        let router = QuestionCreateRouter(appRouter: appRouter)
        return QuestionCreatePresenter(
            interactor: interactor,
            router: router,
            editingQuestion: appRouter.editingQuestion
        )
    }
}
