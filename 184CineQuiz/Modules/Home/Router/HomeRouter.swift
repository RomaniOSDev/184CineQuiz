import Foundation

protocol HomeRouterProtocol {
    func navigateToQuiz(questions: [Question], mode: QuizMode)
    func navigateToMyQuestions()
    func navigateToStatistics()
    func navigateToLeaderboard()
    func navigateToSettings()
    func navigateToGameHistory()
    func navigateToCollections()
    func navigateToFriendSetup()
    func navigateToPackPicker()
}

final class HomeRouter: HomeRouterProtocol {
    private let appRouter: AppRouter

    init(appRouter: AppRouter) {
        self.appRouter = appRouter
    }

    func navigateToQuiz(questions: [Question], mode: QuizMode) {
        appRouter.navigateToQuiz(questions: questions, mode: mode)
    }

    func navigateToMyQuestions() { appRouter.navigateToMyQuestions() }
    func navigateToStatistics() { appRouter.navigateToStatistics() }
    func navigateToLeaderboard() { appRouter.navigateToLeaderboard() }
    func navigateToSettings() { appRouter.navigateToSettings() }
    func navigateToGameHistory() { appRouter.navigateToGameHistory() }
    func navigateToCollections() { appRouter.navigateToCollections() }
    func navigateToFriendSetup() { appRouter.navigateToFriendSetup() }
    func navigateToPackPicker() { appRouter.navigateToPackPicker() }
}

enum HomeModuleBuilder {
    static func build(appRouter: AppRouter) -> HomePresenter {
        let interactor = HomeInteractor()
        let router = HomeRouter(appRouter: appRouter)
        let presenter = HomePresenter(interactor: interactor, router: router)
        presenter.viewDidLoad()
        return presenter
    }
}
