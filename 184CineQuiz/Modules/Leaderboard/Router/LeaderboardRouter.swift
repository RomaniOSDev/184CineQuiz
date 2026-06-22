import Foundation

enum LeaderboardModuleBuilder {
    static func build() -> LeaderboardPresenter {
        let interactor = LeaderboardInteractor()
        let presenter = LeaderboardPresenter(interactor: interactor)
        presenter.viewDidLoad()
        return presenter
    }
}
