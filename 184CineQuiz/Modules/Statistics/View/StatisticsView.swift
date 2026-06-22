import SwiftUI
import Charts

struct StatisticsView: View {
    @Bindable var presenter: StatisticsPresenter

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.lg) {
                generalStatsSection
                categoryStatsSection
                progressChartSection
                achievementsSection
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle("Statistics")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { presenter.updateUI() }
    }

    private var generalStatsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(title: "Overall")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppTheme.Spacing.sm) {
                StatTileCell(icon: "gamecontroller.fill", title: "Games", value: "\(presenter.stats.totalGames)", color: AppTheme.accent)
                StatTileCell(icon: "questionmark.circle.fill", title: "Questions", value: "\(presenter.stats.totalQuestions)", color: AppTheme.accent)
                StatTileCell(icon: "percent", title: "Avg Score", value: String(format: "%.0f%%", presenter.stats.averageScore), color: AppTheme.success)
                StatTileCell(icon: "trophy.fill", title: "Best", value: "\(presenter.stats.bestScore)", color: AppTheme.warning)
            }
        }
        .elevatedCard()
    }

    private var categoryStatsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(title: "Top Categories")
            if presenter.categoryStats.isEmpty {
                Text("Play more games to see category stats.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            } else {
                ForEach(presenter.categoryStats) { stat in
                    HStack(spacing: AppTheme.Spacing.md) {
                        CategoryTagView(category: stat.category)
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.white.opacity(0.1))
                                Capsule()
                                    .fill(AppTheme.accentGradient)
                                    .frame(width: geo.size.width * stat.percentage / 100)
                            }
                        }
                        .frame(height: 6)
                        Text(String(format: "%.0f%%", stat.percentage))
                            .font(.caption.weight(.bold))
                            .foregroundStyle(AppTheme.accent)
                            .frame(width: 36)
                    }
                }
            }
        }
        .glassCard()
    }

    private var progressChartSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            SectionHeaderView(title: "Progress")
            if presenter.dailyGames.isEmpty {
                Text("No game history yet.")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            } else {
                Chart(presenter.dailyGames, id: \.date) { item in
                    BarMark(
                        x: .value("Date", item.date, unit: .day),
                        y: .value("Games", item.count)
                    )
                    .foregroundStyle(AppTheme.accentGradient)
                    .cornerRadius(6)
                }
                .frame(height: 180)
                .chartXAxis {
                    AxisMarks(values: .automatic) { _ in
                        AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5))
                            .foregroundStyle(Color.white.opacity(0.1))
                        AxisValueLabel(format: .dateTime.month(.abbreviated).day())
                            .foregroundStyle(AppTheme.secondaryText)
                    }
                }
                .chartYAxis {
                    AxisMarks { _ in
                        AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5))
                            .foregroundStyle(Color.white.opacity(0.1))
                    }
                }
            }
        }
        .glassCard()
    }

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(
                title: "Achievements",
                subtitle: "\(presenter.achievements.filter(\.isUnlocked).count)/\(presenter.achievements.count) unlocked"
            )
            ForEach(presenter.achievements) { achievement in
                AchievementCell(achievement: achievement)
                if achievement.id != presenter.achievements.last?.id {
                    Divider().overlay(AppTheme.cardBorder)
                }
            }
        }
        .glassCard()
    }
}
