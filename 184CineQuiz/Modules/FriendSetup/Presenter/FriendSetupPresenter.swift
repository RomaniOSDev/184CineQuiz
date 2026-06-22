import Foundation

protocol FriendSetupInteractorProtocol {
    func makeQuestions(for setup: FriendGameSetup) -> [Question]
}

final class FriendSetupInteractor: FriendSetupInteractorProtocol {
    private let questionRepository = QuestionRepository()
    func makeQuestions(for setup: FriendGameSetup) -> [Question] {
        questionRepository.friendQuestions(setup: setup)
    }
}

@Observable
final class FriendSetupPresenter {
    private let interactor: FriendSetupInteractorProtocol
    private let router: FriendSetupRouterProtocol

    var style: FriendGameSetup.Style = .hotSeat
    var playerCount = 2
    var playerNames: [String] = ["Player 1", "Player 2"]
    var questionsPerPlayer = 5

    init(interactor: FriendSetupInteractorProtocol, router: FriendSetupRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func updatePlayerCount(_ count: Int) {
        playerCount = min(max(count, 2), 4)
        while playerNames.count < playerCount {
            playerNames.append("Player \(playerNames.count + 1)")
        }
        while playerNames.count > playerCount {
            playerNames.removeLast()
        }
    }

    func didTapStart() {
        let setup = FriendGameSetup(
            style: style,
            playerNames: playerNames.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) },
            questionsPerPlayer: questionsPerPlayer
        )
        let questions = interactor.makeQuestions(for: setup)
        guard !questions.isEmpty else { return }
        router.startFriendGame(questions: questions, setup: setup)
    }
}

protocol FriendSetupRouterProtocol {
    func startFriendGame(questions: [Question], setup: FriendGameSetup)
}

final class FriendSetupRouter: FriendSetupRouterProtocol {
    private let appRouter: AppRouter
    init(appRouter: AppRouter) { self.appRouter = appRouter }
    func startFriendGame(questions: [Question], setup: FriendGameSetup) {
        appRouter.navigateToQuiz(questions: questions, mode: .friend(setup: setup))
    }
}

enum FriendSetupModuleBuilder {
    static func build(appRouter: AppRouter) -> FriendSetupPresenter {
        FriendSetupPresenter(interactor: FriendSetupInteractor(), router: FriendSetupRouter(appRouter: appRouter))
    }
}
