import SwiftUI

struct ResultsView: View {
    @Bindable var presenter: ResultsPresenter

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.lg) {
                scoreSection
                if let friendResult = presenter.result.friendResult {
                    friendResultSection(friendResult)
                }
                if let streak = presenter.result.survivalStreak {
                    survivalSection(streak)
                }
                statsSection
                questionsSection
                if presenter.showLeaderboardPrompt && !presenter.leaderboardSaved {
                    leaderboardSection
                }
                actionButtons
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle("Results")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }

    private var scoreSection: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            ProgressCircleView(progress: presenter.percentage, color: scoreColor)
            VStack(spacing: 4) {
                Text("\(presenter.score) of \(presenter.total)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(scoreColor)
                Text(resultMessage)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
        .elevatedCard()
    }

    private var resultMessage: String {
        if presenter.percentage >= 0.9 { return "Outstanding performance!" }
        if presenter.percentage >= 0.7 { return "Great job!" }
        if presenter.percentage >= 0.5 { return "Good effort!" }
        return "Keep practicing!"
    }

    private var scoreColor: Color {
        if presenter.percentage > 0.5 { return AppTheme.success }
        if presenter.percentage == 0.5 { return AppTheme.accent }
        return AppTheme.error
    }

    private func survivalSection(_ streak: Int) -> some View {
        HStack(spacing: AppTheme.Spacing.md) {
            IconBadge(icon: "flame.fill", colors: [Color.red, Color.orange], size: 48)
            VStack(alignment: .leading, spacing: 4) {
                Text("Survival Streak")
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                Text("\(streak) correct in a row")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(AppTheme.success)
            }
            Spacer()
        }
        .depthCard(padding: 14)
    }

    private func friendResultSection(_ result: FriendGameResult) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(
                title: result.isTournament ? "Tournament" : "Hot Seat",
                subtitle: "Final standings"
            )
            ForEach(Array(result.playerNames.enumerated()), id: \.offset) { index, name in
                FriendPlayerScoreCell(
                    name: name,
                    score: result.scores[index],
                    isWinner: result.winnerNames.contains(name) && !result.isTie
                )
            }
            if result.isTie {
                HStack {
                    Image(systemName: "equal.circle.fill")
                        .foregroundStyle(AppTheme.warning)
                    Text("It's a tie!")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(AppTheme.warning)
                }
            } else if let winner = result.winnerNames.first {
                HStack {
                    Image(systemName: "crown.fill")
                        .foregroundStyle(AppTheme.success)
                    Text("Winner: \(winner)")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(AppTheme.success)
                }
            }
        }
        .depthCard()
    }

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(title: "Game Stats")
            HStack(spacing: AppTheme.Spacing.sm) {
                StatTileCell(icon: "clock.fill", title: "Avg Time", value: presenter.averageTimePerQuestion, color: AppTheme.accent)
                StatTileCell(icon: "arrow.up.circle.fill", title: "Best Cat.", value: presenter.bestCategory?.rawValue ?? "—", color: AppTheme.success)
            }
            StatTileCell(icon: "arrow.down.circle.fill", title: "Weakest", value: presenter.worstCategory?.rawValue ?? "—", color: AppTheme.error)
        }
        .glassCard()
    }

    private var questionsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: "Breakdown", subtitle: "\(presenter.questionResults.count) questions")
            ForEach(presenter.questionResults, id: \.question.id) { item in
                ResultQuestionCell(
                    question: item.question.question,
                    correctAnswer: item.question.options[item.question.correctOptionIndex],
                    isCorrect: item.isCorrect,
                    isExpanded: presenter.expandedQuestionIDs.contains(item.question.id),
                    action: { presenter.toggleExpanded(item.question.id) }
                )
            }
        }
    }

    private var leaderboardSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(title: "Leaderboard", subtitle: "Save your high score")
            TextField("Your name", text: $presenter.playerName)
                .inputFieldStyle()
            PrimaryButton(title: "Save Score", icon: "trophy.fill", action: presenter.didTapSaveLeaderboard)
                .disabled(presenter.playerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .depthCard()
    }

    private var actionButtons: some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            PrimaryButton(title: "Play Again", icon: "arrow.clockwise", action: presenter.didTapPlayAgain)
            SecondaryButton(title: "Back to Home", icon: "house.fill", action: presenter.didTapHome)
        }
    }
}
