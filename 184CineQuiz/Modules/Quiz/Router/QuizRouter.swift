import Foundation

protocol QuizRouterProtocol {
    func navigateToResults(_ result: QuizResultData)
}

final class QuizRouter: QuizRouterProtocol {
    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func navigateToResults(_ result: QuizResultData) {
        appRouter.navigateToResults(result)
    }
}

enum QuizModuleBuilder {
    static func build(appRouter: AppRouter, questions: [Question], mode: QuizMode) -> QuizPresenter {
        let interactor = QuizInteractor()
        let router = QuizRouter(appRouter: appRouter)
        let presenter = QuizPresenter(
            interactor: interactor,
            router: router,
            statisticsRepository: StatisticsRepository(),
            settingsRepository: SettingsRepository(),
            questions: questions,
            mode: mode
        )
        presenter.viewDidLoad()
        return presenter
    }
}
