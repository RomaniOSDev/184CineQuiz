import SwiftUI

// MARK: - Layout

struct SectionHeaderView: View {
    let title: String
    var subtitle: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.caption.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(AppTheme.accent)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct HeroHeaderView: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            HStack(spacing: AppTheme.Spacing.sm) {
                IconBadge(icon: "film.fill", colors: [AppTheme.accent, AppTheme.accent.opacity(0.5)], size: 52)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 30, weight: .bold, design: .rounded))
                        .foregroundStyle(AppTheme.primaryText)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .elevatedCard()
    }
}

struct IconBadge: View {
    let icon: String
    var colors: [Color] = [AppTheme.accent, AppTheme.accent.opacity(0.6)]
    var size: CGFloat = 44

    var body: some View {
        ZStack {
            Circle()
                .fill(AppTheme.gradient(colors))
                .frame(width: size, height: size)
            Image(systemName: icon)
                .font(.system(size: size * 0.38, weight: .semibold))
                .foregroundStyle(.white)
        }
        .overlay {
            Circle()
                .strokeBorder(Color.white.opacity(0.2), lineWidth: 1)
                .frame(width: size, height: size)
        }
    }
}

// MARK: - Home cells

struct ModeFeatureCard: View {
    let icon: String
    let title: String
    let subtitle: String
    var badge: String?
    var gradientColors: [Color] = [AppTheme.accent, AppTheme.accent.opacity(0.55)]
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.md) {
                IconBadge(icon: icon, colors: gradientColors, size: 50)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.primaryText)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                        .lineLimit(2)
                }
                Spacer(minLength: 0)
                if let badge {
                    Text(badge)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(AppTheme.success.opacity(0.85)))
                }
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.accent.opacity(0.8))
            }
            .depthCard()
        }
        .buttonStyle(.plain)
    }
}

struct MenuRowCell: View {
    let icon: String
    let title: String
    let subtitle: String
    var badge: String?
    var iconColors: [Color] = [AppTheme.accent.opacity(0.9), AppTheme.accent.opacity(0.5)]
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.md) {
                IconBadge(icon: icon, colors: iconColors, size: 42)
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.primaryText)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                Spacer(minLength: 0)
                if let badge {
                    Text(badge)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(AppTheme.accent)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(AppTheme.accent.opacity(0.15)))
                }
                Image(systemName: "chevron.right")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(AppTheme.secondaryText)
            }
            .glassCard(padding: 14)
        }
        .buttonStyle(.plain)
    }
}

struct StreakBannerCell: View {
    let days: Int
    var badgeUnlocked: Bool

    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            ZStack {
                Circle()
                    .fill(AppTheme.successGradient)
                    .frame(width: 48, height: 48)
                Text("🔥")
                    .font(.title2)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text("\(days)-Day Streak")
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                Text(badgeUnlocked ? "7-day badge unlocked!" : "Keep playing daily quizzes")
                    .font(.caption)
                    .foregroundStyle(badgeUnlocked ? AppTheme.success : AppTheme.secondaryText)
            }
            Spacer()
            Text("\(days)")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.success)
        }
        .depthCard()
    }
}

struct StatsOverviewCard: View {
    let games: Int
    let bestScore: String
    let category: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                HStack {
                    SectionHeaderView(title: "Statistics", subtitle: "Tap for full breakdown")
                    Spacer()
                    Image(systemName: "chart.bar.xaxis")
                        .foregroundStyle(AppTheme.accent)
                }
                HStack(spacing: AppTheme.Spacing.sm) {
                    StatTileCell(icon: "gamecontroller.fill", title: "Games", value: "\(games)", color: AppTheme.accent)
                    StatTileCell(icon: "trophy.fill", title: "Best", value: bestScore, color: AppTheme.success)
                    StatTileCell(icon: "tag.fill", title: "Top", value: category, color: AppTheme.warning)
                }
            }
            .depthCard()
        }
        .buttonStyle(.plain)
    }
}

struct StatTileCell: View {
    let icon: String
    let title: String
    let value: String
    var color: Color = AppTheme.accent

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundStyle(color)
            Text(value)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(AppTheme.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(title)
                .font(.caption2)
                .foregroundStyle(AppTheme.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10)
        .background {
            RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous)
                .fill(AppTheme.gradient([color.opacity(0.14), color.opacity(0.04)], start: .topLeading, end: .bottomTrailing))
                .overlay {
                    RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous)
                        .strokeBorder(color.opacity(0.18), lineWidth: 1)
                }
        }
    }
}

// MARK: - List cells

struct LeaderboardRowCell: View {
    let rank: Int
    let name: String
    let mode: String
    let date: String
    let score: Int
    let total: Int

    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            RankBadge(rank: rank)
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                Text("\(mode) · \(date)")
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
            }
            Spacer()
            ScorePill(score: score, total: total)
        }
        .glassCard(padding: 14)
    }
}

struct RankBadge: View {
    let rank: Int

    var body: some View {
        ZStack {
            Circle()
                .fill(rankColor.opacity(0.2))
                .frame(width: 36, height: 36)
            if rank <= 3 {
                Image(systemName: rankIcon)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(rankColor)
            } else {
                Text("\(rank)")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
    }

    private var rankColor: Color {
        switch rank {
        case 1: return AppTheme.success
        case 2: return AppTheme.accent
        case 3: return AppTheme.warning
        default: return AppTheme.secondaryText
        }
    }

    private var rankIcon: String {
        switch rank {
        case 1: return "crown.fill"
        case 2: return "medal.fill"
        case 3: return "medal"
        default: return "number"
        }
    }
}

struct ScorePill: View {
    let score: Int
    let total: Int

    var body: some View {
        Text("\(score)/\(total)")
            .font(.subheadline.weight(.bold))
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule().fill(score >= total / 2 ? AppTheme.successGradient : AppTheme.accentGradient)
            )
    }
}

struct HistoryRowCell: View {
    let mode: String
    let date: String
    let score: Int
    let total: Int
    let isExpanded: Bool
    let action: () -> Void

    private var percentage: Double {
        total > 0 ? Double(score) / Double(total) : 0
    }

    var body: some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            Button(action: action) {
                HStack(spacing: AppTheme.Spacing.md) {
                    MiniProgressRing(progress: percentage, color: scoreColor)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(mode)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppTheme.primaryText)
                            .lineLimit(1)
                        Text(date)
                            .font(.caption)
                            .foregroundStyle(AppTheme.secondaryText)
                    }
                    Spacer()
                    Text("\(score)/\(total)")
                        .font(.headline)
                        .foregroundStyle(scoreColor)
                    Image(systemName: isExpanded ? "chevron.up.circle.fill" : "chevron.down.circle")
                        .foregroundStyle(AppTheme.accent)
                }
            }
            .buttonStyle(.plain)
        }
        .glassCard(padding: 14)
    }

    private var scoreColor: Color {
        percentage > 0.5 ? AppTheme.success : (percentage == 0.5 ? AppTheme.accent : AppTheme.error)
    }
}

struct MiniProgressRing: View {
    let progress: Double
    let color: Color

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.12), lineWidth: 4)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int(progress * 100))")
                .font(.system(size: 9, weight: .bold))
                .foregroundStyle(AppTheme.primaryText)
        }
        .frame(width: 40, height: 40)
    }
}

struct PackRowCell: View {
    let name: String
    let description: String
    let questionCount: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.md) {
                IconBadge(icon: "square.stack.3d.up.fill", colors: [Color.purple, Color.purple.opacity(0.5)])
                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.headline)
                        .foregroundStyle(AppTheme.primaryText)
                    Text(description)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                        .lineLimit(2)
                }
                Spacer()
                VStack(spacing: 2) {
                    Text("\(questionCount)")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(AppTheme.accent)
                    Text("Q")
                        .font(.caption2)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
            .depthCard(padding: 14)
        }
        .buttonStyle(.plain)
    }
}

struct CollectionRowCell: View {
    let name: String
    let questionCount: Int
    let onPlay: () -> Void
    let onEdit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            HStack {
                IconBadge(icon: "folder.fill", colors: [AppTheme.warning, AppTheme.warning.opacity(0.5)], size: 38)
                VStack(alignment: .leading, spacing: 2) {
                    Text(name)
                        .font(.headline)
                        .foregroundStyle(AppTheme.primaryText)
                    Text("\(questionCount) questions")
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                Spacer()
            }
            HStack(spacing: AppTheme.Spacing.sm) {
                Button(action: onPlay) {
                    Label("Play", systemImage: "play.fill")
                        .font(.caption.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(AppTheme.accentGradient)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous))
                }
                Button(action: onEdit) {
                    Label("Edit", systemImage: "pencil")
                        .font(.caption.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.1))
                        .foregroundStyle(AppTheme.primaryText)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous))
                }
            }
        }
        .glassCard(padding: 14)
    }
}

struct AchievementCell: View {
    let achievement: Achievement

    var body: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(
                        achievement.isUnlocked
                            ? AnyShapeStyle(AppTheme.gradient([AppTheme.success.opacity(0.18), AppTheme.success.opacity(0.06)]))
                            : AnyShapeStyle(Color.white.opacity(0.05))
                    )
                    .frame(width: 48, height: 48)
                    .overlay {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .strokeBorder(
                                achievement.isUnlocked ? AppTheme.success.opacity(0.3) : AppTheme.cardBorderSubtle,
                                lineWidth: 1
                            )
                    }
                Text(achievement.icon)
                    .font(.title2)
                    .opacity(achievement.isUnlocked ? 1 : 0.35)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(achievement.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(achievement.isUnlocked ? AppTheme.primaryText : AppTheme.secondaryText)
                Text(achievement.description)
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
            }
            Spacer()
            Image(systemName: achievement.isUnlocked ? "checkmark.seal.fill" : "lock.fill")
                .foregroundStyle(achievement.isUnlocked ? AppTheme.success : AppTheme.secondaryText.opacity(0.5))
        }
        .padding(.vertical, 4)
    }
}

struct QuestionListCell: View {
    let question: Question
    let isFavorite: Bool
    var showDate: Bool = true
    let onFavorite: () -> Void
    var onTap: (() -> Void)?

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.sm) {
            Button(action: onFavorite) {
                Image(systemName: isFavorite ? "star.fill" : "star")
                    .font(.title3)
                    .foregroundStyle(isFavorite ? AppTheme.warning : AppTheme.secondaryText.opacity(0.5))
                    .frame(width: 32)
            }
            .buttonStyle(.plain)

            Button {
                onTap?()
            } label: {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                    Text(question.question)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.primaryText)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                    HStack(spacing: AppTheme.Spacing.xs) {
                        CategoryTagView(category: question.category)
                        StarRatingView(difficulty: question.difficulty)
                        Spacer()
                        if showDate {
                            Text(question.createdAt.formattedShort)
                                .font(.caption2)
                                .foregroundStyle(AppTheme.secondaryText)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)
            .disabled(onTap == nil)
        }
        .glassCard(padding: 14)
    }
}

struct ResultQuestionCell: View {
    let question: String
    let correctAnswer: String
    let isCorrect: Bool
    let isExpanded: Bool
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            Button(action: action) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(isCorrect ? AppTheme.success : AppTheme.error)
                    Text(question)
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.primaryText)
                        .multilineTextAlignment(.leading)
                        .lineLimit(isExpanded ? nil : 2)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
            .buttonStyle(.plain)
            if isExpanded {
                HStack(spacing: 6) {
                    Image(systemName: "lightbulb.fill")
                        .font(.caption)
                        .foregroundStyle(AppTheme.accent)
                    Text(correctAnswer)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                .padding(.leading, 36)
            }
        }
        .glassCard(padding: 14)
    }
}

struct SettingsGroupCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            SectionHeaderView(title: title)
            VStack(spacing: 0) {
                content
            }
            .glassCard(padding: 0)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let title: String
    @Binding var isOn: Bool
    var onChange: () -> Void = {}

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: AppTheme.Spacing.sm) {
                Image(systemName: icon)
                    .foregroundStyle(AppTheme.accent)
                    .frame(width: 24)
                Text(title)
                    .foregroundStyle(AppTheme.primaryText)
            }
        }
        .tint(AppTheme.accent)
        .padding(.horizontal, AppTheme.Spacing.md)
        .padding(.vertical, 12)
        .onChange(of: isOn) { _, _ in onChange() }
    }
}

struct SettingsActionRow: View {
    let icon: String
    let title: String
    var subtitle: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.Spacing.sm) {
                Image(systemName: icon)
                    .foregroundStyle(AppTheme.accent)
                    .frame(width: 24)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .foregroundStyle(AppTheme.primaryText)
                    if let subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundStyle(AppTheme.secondaryText)
                    }
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
            }
            .padding(.horizontal, AppTheme.Spacing.md)
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

struct FilterChipCell: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(isSelected ? AnyShapeStyle(AppTheme.accentGradient) : AnyShapeStyle(Color.white.opacity(0.08)))
                )
                .overlay(
                    Capsule()
                        .stroke(isSelected ? Color.clear : AppTheme.cardBorder, lineWidth: 1)
                )
                .foregroundStyle(.white)
        }
        .buttonStyle(.plain)
    }
}

struct FriendPlayerScoreCell: View {
    let name: String
    let score: Int
    var isWinner: Bool

    var body: some View {
        HStack {
            HStack(spacing: AppTheme.Spacing.sm) {
                Circle()
                    .fill(isWinner ? AppTheme.success.opacity(0.2) : Color.white.opacity(0.08))
                    .frame(width: 32, height: 32)
                    .overlay(
                        Text(String(name.prefix(1)).uppercased())
                            .font(.caption.weight(.bold))
                            .foregroundStyle(isWinner ? AppTheme.success : AppTheme.primaryText)
                    )
                Text(name)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(AppTheme.primaryText)
            }
            Spacer()
            Text("\(score) pts")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(isWinner ? AppTheme.success : AppTheme.accent)
        }
        .padding(.vertical, 4)
    }
}

struct FormSectionCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppTheme.accent)
            content
        }
        .glassCard()
    }
}
