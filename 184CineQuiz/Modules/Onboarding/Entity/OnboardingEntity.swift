import SwiftUI

struct OnboardingPage: Identifiable, Equatable {
    let id: Int
    let imageName: String
    let icon: String
    let title: String
    let subtitle: String
    let accent: Color

    static let all: [OnboardingPage] = [
        OnboardingPage(
            id: 0,
            imageName: HomeWidgetImage.hero.rawValue,
            icon: "film.fill",
            title: "Welcome to Movie Trivia",
            subtitle: "Challenge yourself with questions about cinema classics, blockbusters, and hidden gems.",
            accent: AppTheme.accent
        ),
        OnboardingPage(
            id: 1,
            imageName: HomeWidgetImage.friends.rawValue,
            icon: "gamecontroller.fill",
            title: "Play Your Way",
            subtitle: "Daily quizzes, quick games, survival mode, emoji hints, and multiplayer with friends.",
            accent: AppTheme.success
        ),
        OnboardingPage(
            id: 2,
            imageName: HomeWidgetImage.survival.rawValue,
            icon: "chart.bar.fill",
            title: "Track & Compete",
            subtitle: "Build your streak, unlock achievements, save high scores, and climb the leaderboard.",
            accent: AppTheme.warning
        )
    ]
}
