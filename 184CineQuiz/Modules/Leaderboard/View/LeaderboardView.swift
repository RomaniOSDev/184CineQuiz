import SwiftUI

struct LeaderboardView: View {
    @Bindable var presenter: LeaderboardPresenter

    var body: some View {
        Group {
            if presenter.entries.isEmpty {
                EmptyStateView(
                    title: "No Scores Yet",
                    message: "Score above 70% in a quiz to save your name on the leaderboard.",
                    icon: "trophy"
                )
            } else {
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: AppTheme.Spacing.sm) {
                        ForEach(Array(presenter.entries.enumerated()), id: \.element.id) { index, entry in
                            LeaderboardRowCell(
                                rank: index + 1,
                                name: entry.playerName,
                                mode: entry.modeLabel,
                                date: entry.date.formattedShort,
                                score: entry.score,
                                total: entry.questionsCount
                            )
                        }
                    }
                    .padding()
                }
            }
        }
        .screenBackground()
        .navigationTitle("Leaderboard")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { presenter.reload() }
    }
}
