import Foundation

@Observable
final class LeaderboardPresenter {
    private let interactor: LeaderboardInteractorProtocol

    var entries: [LeaderboardEntry] = []

    init(interactor: LeaderboardInteractorProtocol) {
        self.interactor = interactor
    }

    func viewDidLoad() {
        reload()
    }

    func reload() {
        entries = interactor.loadEntries()
    }
}
