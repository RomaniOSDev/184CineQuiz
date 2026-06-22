import Foundation
import StoreKit
import UIKit

protocol SettingsInteractorProtocol {
    func loadSettings() -> AppSettings
    func saveSettings(_ settings: AppSettings)
    func exportData() -> Data?
    func importData(_ data: Data) throws -> Int
}

final class SettingsInteractor: SettingsInteractorProtocol {
    private let settingsRepository = SettingsRepository()
    private let exportService = ExportImportService()

    func loadSettings() -> AppSettings { settingsRepository.load() }
    func saveSettings(_ settings: AppSettings) { settingsRepository.save(settings) }
    func exportData() -> Data? { exportService.exportUserQuestions() }
    func importData(_ data: Data) throws -> Int { try exportService.importQuestions(from: data) }
}

@Observable
final class SettingsPresenter {
    private let interactor: SettingsInteractorProtocol
    private let router: SettingsRouterProtocol
    var settings: AppSettings = .default
    var importMessage = ""
    var showImportSuccess = false

    init(interactor: SettingsInteractorProtocol, router: SettingsRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() { settings = interactor.loadSettings() }

    func save() { interactor.saveSettings(settings) }

    func exportData() -> Data? { interactor.exportData() }
    func importData(_ data: Data) {
        do {
            let count = try interactor.importData(data)
            importMessage = "Imported \(count) questions."
            showImportSuccess = true
        } catch {
            importMessage = "Import failed. Check the file format."
            showImportSuccess = true
        }
    }

    func didTapRateApp() {
        rateApp()
    }

    func didTapPrivacyPolicy() {
        openLink(.privacyPolicy)
    }

    func didTapTermsOfUse() {
        openLink(.termsOfUse)
    }

    private func openLink(_ link: AppExternalLink) {
        if let url = link.url {
            UIApplication.shared.open(url)
        }
    }

    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}

protocol SettingsRouterProtocol {}
final class SettingsRouter: SettingsRouterProtocol {}

enum SettingsModuleBuilder {
    static func build() -> SettingsPresenter {
        SettingsPresenter(interactor: SettingsInteractor(), router: SettingsRouter())
    }
}
