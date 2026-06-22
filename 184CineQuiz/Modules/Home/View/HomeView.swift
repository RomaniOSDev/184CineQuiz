import SwiftUI

struct HomeView: View {
    @Bindable var presenter: HomePresenter

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.lg) {
                HomeHeroBanner(
                    streak: presenter.stats.dailyStreak,
                    onDailyTap: presenter.didTapDailyQuiz
                )

                if presenter.stats.dailyStreak > 0 {
                    HomeStreakWidget(
                        days: presenter.stats.dailyStreak,
                        badgeUnlocked: presenter.stats.dailyStreak >= 7
                    )
                }

                HomeStatsWidgetGrid(
                    games: presenter.stats.totalGames,
                    bestScore: presenter.stats.bestScoreTotal > 0
                        ? "\(presenter.stats.bestScore)/\(presenter.stats.bestScoreTotal)" : "—",
                    favorites: presenter.stats.favoritesCount,
                    mistakes: presenter.stats.mistakesCount,
                    onStatistics: presenter.didTapStatistics
                )

                playModesSection
                quickActionsSection
                specialModesSection
                librarySection
                moreSection
            }
            .padding(.horizontal)
            .padding(.bottom, AppTheme.Spacing.lg)
        }
        .screenBackground()
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { presenter.refreshStats() }
        .alert("Notice", isPresented: alertBinding) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(presenter.alertMessage)
        }
        .sheet(isPresented: $presenter.showQuickGameSheet) {
            QuickGameSetupSheet(onStart: presenter.didTapQuickGameWithOptions)
        }
    }

    private var alertBinding: Binding<Bool> {
        Binding(
            get: { !presenter.alertMessage.isEmpty },
            set: { if !$0 { presenter.alertMessage = "" } }
        )
    }

    // MARK: - Play Modes (image widgets)

    private var playModesSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "Play Now", subtitle: "Choose your game mode")

            HomePlayModeWidget(
                image: .daily,
                title: "Daily Quiz",
                subtitle: "5 curated questions · same set all day",
                badge: "5 Q",
                isLarge: true,
                action: presenter.didTapDailyQuiz
            )

            HStack(spacing: AppTheme.Spacing.sm) {
                HomePlayModeWidget(
                    image: .quick,
                    title: "Quick Game",
                    subtitle: "10 questions",
                    badge: "10 Q",
                    action: presenter.didTapQuickGame
                )
                HomePlayModeWidget(
                    image: .friends,
                    title: "Friends",
                    subtitle: "2–4 players",
                    action: presenter.didTapFriendGame
                )
            }
        }
    }

    // MARK: - Quick Actions (icon widgets row)

    private var quickActionsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "Quick Actions")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.Spacing.md) {
                    HomeQuickActionWidget(icon: "flame.fill", title: "Survival", tint: .orange, action: presenter.didTapSurvival)
                    HomeQuickActionWidget(icon: "face.smiling", title: "Emoji Quiz", tint: .yellow, action: presenter.didTapEmoji)
                    HomeQuickActionWidget(icon: "star.fill", title: "Favorites", tint: AppTheme.warning, action: presenter.didTapFavorites)
                    HomeQuickActionWidget(icon: "arrow.counterclockwise", title: "Mistakes", tint: AppTheme.error, action: presenter.didTapMistakes)
                    HomeQuickActionWidget(icon: "square.stack.3d.up.fill", title: "Packs", tint: .purple, action: presenter.didTapPacks)
                    HomeQuickActionWidget(icon: "folder.fill", title: "Collections", tint: AppTheme.warning, action: presenter.didTapCollections)
                }
                .padding(.horizontal, 2)
            }
        }
    }

    // MARK: - Special Modes

    private var specialModesSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "Special Modes")
            HomePlayModeWidget(
                image: .survival,
                title: "Survival Mode",
                subtitle: "One mistake ends the run · beat your record",
                isLarge: true,
                action: presenter.didTapSurvival
            )
        }
    }

    // MARK: - Library

    private var librarySection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "Library")
            HomeShortcutRow(
                icon: "pencil.and.list.clipboard",
                title: "My Questions",
                subtitle: "\(presenter.stats.myQuestionsCount) created by you",
                badge: presenter.stats.myQuestionsCount > 0 ? "\(presenter.stats.myQuestionsCount)" : nil,
                action: presenter.didTapMyQuestions
            )
            HomeShortcutRow(
                icon: "square.stack.3d.up.fill",
                title: "Question Packs",
                subtitle: "Marvel · Oscar · 90s Movies",
                action: presenter.didTapPacks
            )
            HomeShortcutRow(
                icon: "folder.fill",
                title: "My Collections",
                subtitle: "Custom question groups",
                action: presenter.didTapCollections
            )
        }
    }

    // MARK: - More

    private var moreSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "More")
            HomeShortcutRow(
                icon: "clock.arrow.circlepath",
                title: "Game History",
                subtitle: "Review past sessions",
                action: presenter.didTapGameHistory
            )
            HomeShortcutRow(
                icon: "trophy.fill",
                title: "Leaderboard",
                subtitle: "Top scores",
                action: presenter.didTapLeaderboard
            )
            HomeShortcutRow(
                icon: "gearshape.fill",
                title: "Settings",
                subtitle: "Timer, sound, export",
                action: presenter.didTapSettings
            )
        }
    }
}

struct QuickGameSetupSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedCategory: QuestionCategory?
    @State private var selectedDifficulty: DifficultyFilter = .mixed
    let onStart: (QuestionCategory?, DifficultyFilter) -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.Spacing.lg) {
                    ZStack(alignment: .bottomLeading) {
                        Image(HomeWidgetImage.quick.rawValue)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 120)
                            .clipped()
                        LinearGradient(colors: [.clear, .black.opacity(0.7)], startPoint: .top, endPoint: .bottom)
                        Text("Quick Game Setup")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding(12)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))

                    FormSectionCard(title: "Category") {
                        Picker("Category", selection: $selectedCategory) {
                            Text("All Categories").tag(Optional<QuestionCategory>.none)
                            ForEach(QuestionCategory.allCases, id: \.self) { cat in
                                Text(cat.rawValue).tag(Optional(cat))
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(AppTheme.accent)
                    }
                    FormSectionCard(title: "Difficulty") {
                        Picker("Difficulty", selection: $selectedDifficulty) {
                            ForEach(DifficultyFilter.allCases, id: \.self) { diff in
                                Text(diff.rawValue).tag(diff)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    PrimaryButton(title: "Start Game", icon: "play.fill", action: {
                        onStart(selectedCategory, selectedDifficulty)
                        dismiss()
                    })
                }
                .padding()
            }
            .screenBackground()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
        }
        .presentationDetents([.medium, .large])
        .preferredColorScheme(.dark)
    }
}
