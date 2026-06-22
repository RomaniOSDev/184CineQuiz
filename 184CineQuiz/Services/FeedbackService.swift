import Foundation
import UIKit
import AudioToolbox

final class FeedbackService {
    static let shared = FeedbackService()

    private let settingsRepository = SettingsRepository()

    func playCorrect() {
        guard settingsRepository.load().soundEnabled else { return }
        AudioServicesPlaySystemSound(1057)
    }

    func playWrong() {
        guard settingsRepository.load().soundEnabled else { return }
        AudioServicesPlaySystemSound(1053)
    }

    func hapticSuccess() {
        guard settingsRepository.load().hapticsEnabled else { return }
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    func hapticError() {
        guard settingsRepository.load().hapticsEnabled else { return }
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.error)
    }
}
