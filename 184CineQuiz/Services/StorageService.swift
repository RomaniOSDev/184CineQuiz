import Foundation

enum StorageKey {
    static let questions = "cinequiz_questions"
    static let leaderboard = "cinequiz_leaderboard"
    static let statistics = "cinequiz_statistics"
    static let didSeedQuestions = "cinequiz_did_seed"
    static let settings = "cinequiz_settings"
    static let gameHistory = "cinequiz_game_history"
    static let collections = "cinequiz_collections"
}

protocol StorageServiceProtocol {
    func save<T: Codable>(_ items: [T], forKey key: String)
    func load<T: Codable>(forKey key: String) -> [T]
    func delete(forKey key: String)
    func append<T: Codable>(_ item: T, forKey key: String)
    func saveObject<T: Codable>(_ object: T, forKey key: String)
    func loadObject<T: Codable>(forKey key: String) -> T?
    func saveBool(_ value: Bool, forKey key: String)
    func loadBool(forKey key: String) -> Bool
}

final class UserDefaultsStorageService: StorageServiceProtocol {
    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func save<T: Codable>(_ items: [T], forKey key: String) {
        guard let data = try? encoder.encode(items) else { return }
        defaults.set(data, forKey: key)
    }

    func load<T: Codable>(forKey key: String) -> [T] {
        guard let data = defaults.data(forKey: key),
              let items = try? decoder.decode([T].self, from: data) else {
            return []
        }
        return items
    }

    func delete(forKey key: String) {
        defaults.removeObject(forKey: key)
    }

    func append<T: Codable>(_ item: T, forKey key: String) {
        var items: [T] = load(forKey: key)
        items.append(item)
        save(items, forKey: key)
    }

    func saveObject<T: Codable>(_ object: T, forKey key: String) {
        guard let data = try? encoder.encode(object) else { return }
        defaults.set(data, forKey: key)
    }

    func loadObject<T: Codable>(forKey key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? decoder.decode(T.self, from: data)
    }

    func saveBool(_ value: Bool, forKey key: String) {
        defaults.set(value, forKey: key)
    }

    func loadBool(forKey key: String) -> Bool {
        defaults.bool(forKey: key)
    }
}
