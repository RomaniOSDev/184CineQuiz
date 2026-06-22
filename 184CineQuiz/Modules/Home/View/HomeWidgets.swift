import SwiftUI

// MARK: - Home Widget Components

enum HomeWidgetImage: String {
    case hero = "home_hero"
    case daily = "home_daily"
    case quick = "home_quick"
    case friends = "home_friends"
    case survival = "home_survival"
}

struct HomeHeroBanner: View {
    let streak: Int
    let onDailyTap: () -> Void

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(HomeWidgetImage.hero.rawValue)
                .resizable()
                .scaledToFill()
                .frame(height: 200)
                .clipped()

            LinearGradient(
                colors: [.clear, AppTheme.background.opacity(0.3), AppTheme.background.opacity(0.92)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    if streak > 0 {
                        HomeMiniBadge(icon: "flame.fill", text: "\(streak)d", color: AppTheme.success)
                    }
                    HomeMiniBadge(icon: "film.fill", text: "Movie Trivia", color: AppTheme.accent)
                }
                Text("Test Your Cinema Knowledge")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                Button(action: onDailyTap) {
                    HStack(spacing: 6) {
                        Image(systemName: "play.fill")
                        Text("Start Daily Quiz")
                            .font(.subheadline.weight(.bold))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Capsule().fill(AppTheme.accentGradient))
                }
            }
            .padding(16)
        }
        .frame(height: 200)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.xl, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.xl, style: .continuous)
                .strokeBorder(AppTheme.cardBorder, lineWidth: 1)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(AppTheme.Depth.shadowOpacity), radius: AppTheme.Depth.shadowRadius, y: AppTheme.Depth.shadowY)
    }
}

struct HomeMiniBadge: View {
    let icon: String
    let text: String
    var color: Color = AppTheme.accent

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption2)
            Text(text)
                .font(.caption.weight(.bold))
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(Capsule().fill(color.opacity(0.85)))
    }
}

struct HomeStatsWidgetGrid: View {
    let games: Int
    let bestScore: String
    let favorites: Int
    let mistakes: Int
    let onStatistics: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            HStack {
                SectionHeaderView(title: "Your Stats")
                Spacer()
                Button(action: onStatistics) {
                    Text("See All")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.accent)
                }
            }
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppTheme.Spacing.sm) {
                HomeStatWidget(icon: "gamecontroller.fill", title: "Games", value: "\(games)", tint: AppTheme.accent)
                HomeStatWidget(icon: "trophy.fill", title: "Best", value: bestScore, tint: AppTheme.success)
                HomeStatWidget(icon: "star.fill", title: "Favorites", value: "\(favorites)", tint: AppTheme.warning)
                HomeStatWidget(icon: "arrow.counterclockwise", title: "Mistakes", value: "\(mistakes)", tint: AppTheme.error)
            }
        }
    }
}

struct HomeStatWidget: View {
    let icon: String
    let title: String
    let value: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(tint)
                Spacer()
            }
            Text(value)
                .font(.title2.weight(.bold))
                .foregroundStyle(AppTheme.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(title)
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryText)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                .fill(AppTheme.gradient([tint.opacity(0.14), tint.opacity(0.04)], start: .topLeading, end: .bottomTrailing))
                .overlay {
                    RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                        .fill(AppTheme.topShine)
                }
                .overlay {
                    RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                        .strokeBorder(tint.opacity(0.22), lineWidth: 1)
                }
        }
    }
}

struct HomePlayModeWidget: View {
    let image: HomeWidgetImage
    let title: String
    let subtitle: String
    var badge: String?
    var isLarge: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .bottomLeading) {
                Image(image.rawValue)
                    .resizable()
                    .scaledToFill()
                    .frame(height: isLarge ? 160 : 130)
                    .clipped()

                LinearGradient(
                    colors: [.clear, Color.black.opacity(0.35), Color.black.opacity(0.82)],
                    startPoint: .top,
                    endPoint: .bottom
                )

                VStack(alignment: .leading, spacing: 4) {
                    if let badge {
                        Text(badge)
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(AppTheme.accent))
                    }
                    Text(title)
                        .font(isLarge ? .headline : .subheadline.weight(.bold))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(2)
                }
                .padding(12)
            }
            .frame(height: isLarge ? 160 : 130)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                    .strokeBorder(AppTheme.cardBorder, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
    }
}

struct HomeQuickActionWidget: View {
    let icon: String
    let title: String
    var tint: Color = AppTheme.accent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(AppTheme.gradient([tint.opacity(0.22), tint.opacity(0.08)], start: .topLeading, end: .bottomTrailing))
                        .frame(width: 52, height: 52)
                        .overlay {
                            Circle()
                                .strokeBorder(tint.opacity(0.25), lineWidth: 1)
                        }
                    Image(systemName: icon)
                        .font(.title3)
                        .foregroundStyle(tint)
                }
                Text(title)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(AppTheme.primaryText)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(width: 76)
        }
        .buttonStyle(.plain)
    }
}

struct HomeShortcutRow: View {
    let icon: String
    let title: String
    let subtitle: String
    var badge: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundStyle(AppTheme.accent)
                    .frame(width: 36, height: 36)
                    .background(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(AppTheme.accent.opacity(0.12))
                    )
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.primaryText)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                Spacer()
                if let badge {
                    Text(badge)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(AppTheme.accent)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(AppTheme.accent.opacity(0.12)))
                }
                Image(systemName: "chevron.right")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(AppTheme.secondaryText)
            }
            .padding(12)
            .background {
                DepthCardBackground(radius: AppTheme.Radius.md)
            }
        }
        .buttonStyle(.plain)
    }
}

struct HomeStreakWidget: View {
    let days: Int
    let badgeUnlocked: Bool

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(AppTheme.successGradient)
                    .frame(width: 56, height: 56)
                    .overlay {
                        Circle()
                            .strokeBorder(Color.white.opacity(0.2), lineWidth: 1)
                    }
                Text("🔥")
                    .font(.title)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text("\(days)-Day Streak")
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                Text(badgeUnlocked ? "7-day badge unlocked!" : "Play daily to keep it going")
                    .font(.caption)
                    .foregroundStyle(badgeUnlocked ? AppTheme.success : AppTheme.secondaryText)
            }
            Spacer()
            VStack(spacing: 2) {
                Text("\(days)")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.success)
                Text("days")
                    .font(.caption2)
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                .fill(AppTheme.gradient([AppTheme.success.opacity(0.12), AppTheme.success.opacity(0.03)], start: .topLeading, end: .bottomTrailing))
                .overlay {
                    RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                        .fill(AppTheme.topShine)
                }
                .overlay {
                    RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                        .strokeBorder(AppTheme.success.opacity(0.28), lineWidth: 1)
                }
        }
    }
}
