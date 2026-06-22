import Foundation

final class SettingsRepository {
    private let storage: StorageServiceProtocol

    init(storage: StorageServiceProtocol = UserDefaultsStorageService()) {
        self.storage = storage
    }

    func load() -> AppSettings {
        storage.loadObject(forKey: StorageKey.settings) ?? .default
    }

    func save(_ settings: AppSettings) {
        storage.saveObject(settings, forKey: StorageKey.settings)
    }
}

final class GameHistoryRepository {
    private let storage: StorageServiceProtocol

    init(storage: StorageServiceProtocol = UserDefaultsStorageService()) {
        self.storage = storage
    }

    func allRecords() -> [GameSessionRecord] {
        storage.load(forKey: StorageKey.gameHistory)
            .sorted { $0.date > $1.date }
    }

    func saveRecord(_ record: GameSessionRecord) {
        storage.append(record, forKey: StorageKey.gameHistory)
    }

    func record(for id: UUID) -> GameSessionRecord? {
        allRecords().first { $0.id == id }
    }
}

final class CollectionsRepository {
    private let storage: StorageServiceProtocol

    init(storage: StorageServiceProtocol = UserDefaultsStorageService()) {
        self.storage = storage
    }

    func allCollections() -> [QuestionCollection] {
        storage.load(forKey: StorageKey.collections)
            .sorted { $0.createdAt > $1.createdAt }
    }

    func save(_ collection: QuestionCollection) {
        var items = allCollections()
        if let index = items.firstIndex(where: { $0.id == collection.id }) {
            items[index] = collection
        } else {
            items.append(collection)
        }
        storage.save(items, forKey: StorageKey.collections)
    }

    func delete(id: UUID) {
        var items = allCollections()
        items.removeAll { $0.id == id }
        storage.save(items, forKey: StorageKey.collections)
    }
}

struct ExportBundle: Codable {
    let questions: [Question]
    let exportedAt: Date
}

final class ExportImportService {
    private let questionRepository: QuestionRepository

    init(questionRepository: QuestionRepository = QuestionRepository()) {
        self.questionRepository = questionRepository
    }

    func exportUserQuestions() -> Data? {
        let bundle = ExportBundle(
            questions: questionRepository.userQuestions(),
            exportedAt: Date()
        )
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        return try? encoder.encode(bundle)
    }

    func importQuestions(from data: Data) throws -> Int {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let bundle = try decoder.decode(ExportBundle.self, from: data)
        for question in bundle.questions {
            var imported = question
            imported.createdByUser = true
            questionRepository.saveQuestion(imported)
        }
        return bundle.questions.count
    }
}
