import Foundation

struct AppSettings: Codable, Equatable {
    var timerEnabled: Bool = true
    var timerDuration: Int = 15
    var soundEnabled: Bool = true
    var hapticsEnabled: Bool = true
    var hintsEnabled: Bool = true
    var hasCompletedOnboarding: Bool = false

    static let `default` = AppSettings()
}

enum TimerDurationOption: Int, CaseIterable, Identifiable {
    case ten = 10
    case fifteen = 15
    case thirty = 30

    var id: Int { rawValue }
    var label: String { "\(rawValue)s" }
}
