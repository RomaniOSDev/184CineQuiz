import SwiftUI

extension View {
    /// Full-screen backdrop — single static gradient stack, no animation
    func screenBackground() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(ScreenBackdrop())
    }

    /// Standard card — gradient + inner shine, NO shadow (safe for lists)
    func depthCard(padding inset: CGFloat = AppTheme.Spacing.md, radius: CGFloat = AppTheme.Radius.md) -> some View {
        padding(inset)
            .background {
                DepthCardBackground(radius: radius, elevated: false)
            }
    }

    func glassCard(padding inset: CGFloat = AppTheme.Spacing.md) -> some View {
        depthCard(padding: inset)
    }

    func cardStyle() -> some View {
        depthCard()
    }

    /// Featured card — one soft shadow, use sparingly (hero / CTA)
    func depthElevated(padding inset: CGFloat = AppTheme.Spacing.md, radius: CGFloat = AppTheme.Radius.lg) -> some View {
        padding(inset)
            .background {
                DepthCardBackground(radius: radius, elevated: true)
            }
    }

    func elevatedCard(padding inset: CGFloat = AppTheme.Spacing.md) -> some View {
        depthElevated(padding: inset)
    }

    /// Input fields — inset look without shadow
    func inputFieldStyle() -> some View {
        padding(AppTheme.Spacing.sm)
            .background {
                RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous)
                    .fill(Color.black.opacity(0.22))
                    .overlay {
                        RoundedRectangle(cornerRadius: AppTheme.Radius.sm, style: .continuous)
                            .strokeBorder(AppTheme.cardBorderSubtle, lineWidth: 1)
                    }
            }
            .foregroundStyle(AppTheme.primaryText)
    }

    /// Accent glow behind featured content — radial fill, no blur shadow
    func accentGlow(_ color: Color = AppTheme.accent, intensity: Double = 0.15) -> some View {
        background {
            RadialGradient(
                colors: [color.opacity(intensity), .clear],
                center: .center,
                startRadius: 0,
                endRadius: 120
            )
            .allowsHitTesting(false)
        }
    }

    /// Wrap screen content with consistent nav-area spacing
    func screenContent() -> some View {
        scrollIndicators(.hidden)
    }
}

/// Lazy stack wrapper — prefer over VStack in long scroll views
struct ScreenScroll<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.md) {
                content
            }
            .padding(.horizontal)
            .padding(.bottom, AppTheme.Spacing.lg)
        }
        .screenBackground()
    }
}
