import Foundation

protocol OnboardingInteractorProtocol {
    func markOnboardingComplete()
}

final class OnboardingInteractor: OnboardingInteractorProtocol {
    private let settingsRepository: SettingsRepository

    init(settingsRepository: SettingsRepository = SettingsRepository()) {
        self.settingsRepository = settingsRepository
    }

    func markOnboardingComplete() {
        var settings = settingsRepository.load()
        settings.hasCompletedOnboarding = true
        settingsRepository.save(settings)
    }
}

protocol OnboardingRouterProtocol {
    func finishOnboarding()
}

final class OnboardingRouter: OnboardingRouterProtocol {
    private let onComplete: () -> Void

    init(onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
    }

    func finishOnboarding() {
        onComplete()
    }
}

@Observable
final class OnboardingPresenter {
    private let interactor: OnboardingInteractorProtocol
    private let router: OnboardingRouterProtocol

    let pages = OnboardingPage.all
    var currentPage = 0

    var isLastPage: Bool { currentPage >= pages.count - 1 }

    init(interactor: OnboardingInteractorProtocol, router: OnboardingRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func didTapContinue() {
        if isLastPage {
            completeOnboarding()
        } else {
            currentPage += 1
        }
    }

    func didTapSkip() {
        completeOnboarding()
    }

    private func completeOnboarding() {
        interactor.markOnboardingComplete()
        router.finishOnboarding()
    }
}

enum OnboardingModuleBuilder {
    static func build(onComplete: @escaping () -> Void) -> OnboardingPresenter {
        OnboardingPresenter(
            interactor: OnboardingInteractor(),
            router: OnboardingRouter(onComplete: onComplete)
        )
    }
}
