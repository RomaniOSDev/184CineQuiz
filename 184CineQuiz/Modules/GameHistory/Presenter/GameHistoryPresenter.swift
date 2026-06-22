import Foundation

protocol GameHistoryInteractorProtocol {
    func loadRecords() -> [GameSessionRecord]
    func questions(for record: GameSessionRecord) -> [(Question, Bool)]
}

final class GameHistoryInteractor: GameHistoryInteractorProtocol {
    private let historyRepository = GameHistoryRepository()
    private let questionRepository = QuestionRepository()

    func loadRecords() -> [GameSessionRecord] { historyRepository.allRecords() }

    func questions(for record: GameSessionRecord) -> [(Question, Bool)] {
        zip(record.questionIDs, record.answerResults).compactMap { id, result in
            guard let q = questionRepository.question(by: id) else { return nil }
            return (q, result)
        }
    }
}

@Observable
final class GameHistoryPresenter {
    private let interactor: GameHistoryInteractorProtocol
    var records: [GameSessionRecord] = []
    var expandedID: UUID?

    init(interactor: GameHistoryInteractorProtocol) {
        self.interactor = interactor
    }

    func viewDidLoad() { records = interactor.loadRecords() }
    func toggle(_ id: UUID) { expandedID = expandedID == id ? nil : id }
    func details(for record: GameSessionRecord) -> [(Question, Bool)] {
        interactor.questions(for: record)
    }
}

enum GameHistoryModuleBuilder {
    static func build() -> GameHistoryPresenter {
        let presenter = GameHistoryPresenter(interactor: GameHistoryInteractor())
        presenter.viewDidLoad()
        return presenter
    }
}
