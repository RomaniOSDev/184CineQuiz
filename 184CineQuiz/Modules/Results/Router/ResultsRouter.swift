import Foundation

protocol ResultsRouterProtocol {
    func navigateToQuiz(mode: QuizMode, repository: QuestionRepository)
    func navigateToHome()
}

final class ResultsRouter: ResultsRouterProtocol {
    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func navigateToQuiz(mode: QuizMode, repository: QuestionRepository) {
        let questions = QuizQuestionProvider.questions(for: mode, repository: repository)
        guard !questions.isEmpty else { return }
        appRouter.popToRoot()
        appRouter.navigateToQuiz(questions: questions, mode: mode)
    }

    func navigateToHome() {
        appRouter.popToRoot()
    }
}

enum ResultsModuleBuilder {
    static func build(appRouter: AppRouter, result: QuizResultData) -> ResultsPresenter {
        let interactor = ResultsInteractor()
        let router = ResultsRouter(appRouter: appRouter)
        let presenter = ResultsPresenter(interactor: interactor, router: router, result: result)
        presenter.viewDidLoad()
        return presenter
    }
}
