import SwiftUI

struct ContentView: View {
    @State private var appRouter = AppRouter()
    @State private var homePresenter: HomePresenter?
    @State private var showOnboarding = !SettingsRepository().load().hasCompletedOnboarding

    var body: some View {
        Group {
            if showOnboarding {
                OnboardingModuleContainer(onComplete: completeOnboarding)
            } else {
                mainNavigation
            }
        }
        .preferredColorScheme(.dark)
        .tint(AppTheme.accent)
        .onAppear {
            CineQuizApp.configureAppearance()
            bootstrapHomeIfNeeded()
        }
    }

    private var mainNavigation: some View {
        NavigationStack(path: $appRouter.path) {
            Group {
                if let homePresenter {
                    HomeView(presenter: homePresenter)
                } else {
                    ProgressView().tint(AppTheme.accent)
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                destination(for: route)
            }
        }
    }

    private func bootstrapHomeIfNeeded() {
        guard homePresenter == nil else { return }
        let presenter = HomeModuleBuilder.build(appRouter: appRouter)
        homePresenter = presenter
        appRouter.homePresenter = presenter
    }

    private func completeOnboarding() {
        withAnimation(.easeInOut(duration: 0.35)) {
            showOnboarding = false
        }
        bootstrapHomeIfNeeded()
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .quiz:
            QuizModuleContainer(
                appRouter: appRouter,
                questions: appRouter.pendingQuestions,
                mode: appRouter.pendingMode
            )
        case .myQuestions:
            MyQuestionsModuleContainer(appRouter: appRouter)
        case .questionCreate, .questionEdit:
            QuestionCreateModuleContainer(appRouter: appRouter)
        case .results:
            if let result = appRouter.pendingResult {
                ResultsModuleContainer(appRouter: appRouter, result: result)
            }
        case .statistics:
            StatisticsModuleContainer()
        case .leaderboard:
            LeaderboardModuleContainer()
        case .settings:
            SettingsModuleContainer()
        case .gameHistory:
            GameHistoryModuleContainer()
        case .collections:
            CollectionsModuleContainer(appRouter: appRouter)
        case .friendSetup:
            FriendSetupModuleContainer(appRouter: appRouter)
        case .packPicker:
            PackPickerModuleContainer(appRouter: appRouter)
        }
    }
}

// MARK: - Module Containers (preserve presenter state)

struct MyQuestionsModuleContainer: View {
    @State private var presenter: MyQuestionsPresenter
    init(appRouter: AppRouter) {
        _presenter = State(wrappedValue: MyQuestionsModuleBuilder.build(appRouter: appRouter))
    }
    var body: some View { MyQuestionsView(presenter: presenter) }
}

struct QuestionCreateModuleContainer: View {
    @State private var presenter: QuestionCreatePresenter
    init(appRouter: AppRouter) {
        _presenter = State(wrappedValue: QuestionCreateModuleBuilder.build(appRouter: appRouter))
    }
    var body: some View { QuestionCreateView(presenter: presenter) }
}

struct ResultsModuleContainer: View {
    @State private var presenter: ResultsPresenter
    init(appRouter: AppRouter, result: QuizResultData) {
        _presenter = State(wrappedValue: ResultsModuleBuilder.build(appRouter: appRouter, result: result))
    }
    var body: some View { ResultsView(presenter: presenter) }
}

struct StatisticsModuleContainer: View {
    @State private var presenter = StatisticsModuleBuilder.build()
    var body: some View { StatisticsView(presenter: presenter) }
}

struct LeaderboardModuleContainer: View {
    @State private var presenter = LeaderboardModuleBuilder.build()
    var body: some View { LeaderboardView(presenter: presenter) }
}

struct SettingsModuleContainer: View {
    @State private var presenter = SettingsModuleBuilder.build()
    var body: some View { SettingsView(presenter: presenter) }
}

struct GameHistoryModuleContainer: View {
    @State private var presenter = GameHistoryModuleBuilder.build()
    var body: some View { GameHistoryView(presenter: presenter) }
}

struct CollectionsModuleContainer: View {
    @State private var presenter: CollectionsPresenter
    init(appRouter: AppRouter) {
        _presenter = State(wrappedValue: CollectionsModuleBuilder.build(appRouter: appRouter))
    }
    var body: some View { CollectionsView(presenter: presenter) }
}

struct FriendSetupModuleContainer: View {
    @State private var presenter: FriendSetupPresenter
    init(appRouter: AppRouter) {
        _presenter = State(wrappedValue: FriendSetupModuleBuilder.build(appRouter: appRouter))
    }
    var body: some View { FriendSetupView(presenter: presenter) }
}

struct PackPickerModuleContainer: View {
    @State private var presenter: PackPickerPresenter
    init(appRouter: AppRouter) {
        _presenter = State(wrappedValue: PackPickerModuleBuilder.build(appRouter: appRouter))
    }
    var body: some View { PackPickerView(presenter: presenter) }
}

#Preview {
    ContentView()
}
