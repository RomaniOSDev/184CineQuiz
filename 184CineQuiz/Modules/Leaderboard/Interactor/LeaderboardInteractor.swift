import Foundation

protocol LeaderboardInteractorProtocol {
    func loadEntries() -> [LeaderboardEntry]
}

final class LeaderboardInteractor: LeaderboardInteractorProtocol {
    private let repository: LeaderboardRepository

    init(repository: LeaderboardRepository = LeaderboardRepository()) {
        self.repository = repository
    }

    func loadEntries() -> [LeaderboardEntry] {
        repository.allEntries()
    }
}
