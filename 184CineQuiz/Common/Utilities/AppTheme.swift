import SwiftUI

// MARK: - Design Tokens (static, no per-frame allocation)

enum AppTheme {
    static let background = Color("BackgroundPrimary")
    static let accent = Color("AccentBlue")
    static let success = Color("SuccessGreen")
    static let primaryText = Color.white
    static let secondaryText = Color.secondary
    static let error = Color.red
    static let warning = Color.orange

    static let cardFill = Color.white.opacity(0.07)
    static let cardFillDeep = Color.white.opacity(0.05)
    static let cardBorder = Color.white.opacity(0.14)
    static let cardBorderSubtle = Color.white.opacity(0.08)
    static let innerHighlight = Color.white.opacity(0.07)

    enum Radius {
        static let sm: CGFloat = 10
        static let md: CGFloat = 16
        static let lg: CGFloat = 22
        static let xl: CGFloat = 28
    }

    enum Spacing {
        static let xs: CGFloat = 6
        static let sm: CGFloat = 10
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
    }

    enum Depth {
        /// Soft shadow — only for 1–2 hero elements per screen
        static let shadowOpacity: Double = 0.28
        static let shadowRadius: CGFloat = 10
        static let shadowY: CGFloat = 5
    }

    static func gradient(_ colors: [Color], start: UnitPoint = .topLeading, end: UnitPoint = .bottomTrailing) -> LinearGradient {
        LinearGradient(colors: colors, startPoint: start, endPoint: end)
    }

    static let accentGradient = gradient([accent, Color(red: 0.05, green: 0.38, blue: 0.82)])
    static let successGradient = gradient([success, Color(red: 0.05, green: 0.72, blue: 0.22)])
    static let surfaceGradient = gradient([
        Color.white.opacity(0.11),
        Color.white.opacity(0.04),
        Color.white.opacity(0.02)
    ], start: .top, end: .bottom)
    static let surfaceGradientDeep = gradient([
        Color.white.opacity(0.08),
        Color.white.opacity(0.02)
    ], start: .topLeading, end: .bottomTrailing)
    static let topShine = gradient([
        Color.white.opacity(0.10),
        Color.white.opacity(0.02),
        Color.clear
    ], start: .top, end: .bottom)
    static let screenGlow = RadialGradient(
        colors: [accent.opacity(0.14), accent.opacity(0.04), .clear],
        center: .topTrailing,
        startRadius: 10,
        endRadius: 420
    )
    static let screenGlowBottom = RadialGradient(
        colors: [success.opacity(0.06), .clear],
        center: .bottomLeading,
        startRadius: 10,
        endRadius: 350
    )
}

// MARK: - Reusable card backgrounds (struct = cheap, no shadow on lists)

struct DepthCardBackground: View {
    var radius: CGFloat = AppTheme.Radius.md
    var elevated: Bool = false

    var body: some View {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
            .fill(AppTheme.surfaceGradientDeep)
            .overlay {
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .fill(AppTheme.topShine)
            }
            .overlay {
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .strokeBorder(AppTheme.cardBorder, lineWidth: 1)
            }
            .shadow(
                color: elevated ? .black.opacity(AppTheme.Depth.shadowOpacity) : .clear,
                radius: elevated ? AppTheme.Depth.shadowRadius : 0,
                y: elevated ? AppTheme.Depth.shadowY : 0
            )
    }
}

struct DepthButtonBackground: View {
    var colors: [Color]
    var radius: CGFloat = AppTheme.Radius.md

    var body: some View {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
            .fill(AppTheme.gradient(colors))
            .overlay {
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.22), Color.clear],
                            startPoint: .top,
                            endPoint: .center
                        )
                    )
            }
            .overlay {
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.18), lineWidth: 1)
            }
    }
}

struct ScreenBackdrop: View {
    var body: some View {
        ZStack {
            AppTheme.background
            AppTheme.screenGlow
            AppTheme.screenGlowBottom
        }
        .ignoresSafeArea()
    }
}

struct ScreenHeaderBar: View {
    let title: String
    var subtitle: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.largeTitle.bold())
                .foregroundStyle(AppTheme.primaryText)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppTheme.Spacing.md)
        .background {
            DepthCardBackground(radius: AppTheme.Radius.lg)
        }
    }
}
