import SwiftUI

struct OnboardingView: View {
    @Bindable var presenter: OnboardingPresenter

    private let bottomPanelHeight: CGFloat = 148

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                AppTheme.background.ignoresSafeArea()

                TabView(selection: $presenter.currentPage) {
                    ForEach(presenter.pages) { page in
                        OnboardingPageView(
                            page: page,
                            availableHeight: geo.size.height - bottomPanelHeight,
                            topInset: geo.safeAreaInsets.top
                        )
                        .tag(page.id)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .contentMargins(0, for: .scrollContent)
                .animation(.easeInOut(duration: 0.25), value: presenter.currentPage)

                VStack(spacing: 0) {
                    Spacer()
                    bottomPanel
                        .frame(height: bottomPanelHeight)
                }

                skipButton
                    .padding(.horizontal, AppTheme.Spacing.md)
                    .padding(.top, geo.safeAreaInsets.top + 4)
            }
        }
        .ignoresSafeArea()
        .preferredColorScheme(.dark)
        .tint(AppTheme.accent)
    }

    private var skipButton: some View {
        HStack {
            Spacer()
            if !presenter.isLastPage {
                Button("Skip", action: presenter.didTapSkip)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial, in: Capsule())
            }
        }
    }

    private var bottomPanel: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            HStack(spacing: 8) {
                ForEach(presenter.pages) { page in
                    Capsule()
                        .fill(page.id == presenter.currentPage ? presenter.pages[presenter.currentPage].accent : Color.white.opacity(0.22))
                        .frame(width: page.id == presenter.currentPage ? 26 : 8, height: 8)
                        .animation(.easeInOut(duration: 0.25), value: presenter.currentPage)
                }
            }

            PrimaryButton(
                title: presenter.isLastPage ? "Get Started" : "Continue",
                icon: presenter.isLastPage ? "play.fill" : "arrow.right",
                color: presenter.pages[presenter.currentPage].accent,
                action: presenter.didTapContinue
            )
            .padding(.horizontal, AppTheme.Spacing.md)
        }
        .padding(.bottom, AppTheme.Spacing.md)
        .background(AppTheme.background)
    }
}

private struct OnboardingPageView: View {
    let page: OnboardingPage
    let availableHeight: CGFloat
    let topInset: CGFloat

    private var heroHeight: CGFloat {
        availableHeight * 0.58 + topInset
    }

    var body: some View {
        VStack(spacing: 0) {
            heroSection
            contentSection
        }
        .padding(.top, -topInset)
    }

    private var heroSection: some View {
        ZStack(alignment: .bottom) {
            Image(page.imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: heroHeight)
                .clipped()

            LinearGradient(
                colors: [
                    Color.black.opacity(0.42),
                    Color.black.opacity(0.08),
                    Color.clear,
                    Color.clear
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            LinearGradient(
                colors: [
                    .clear,
                    page.accent.opacity(0.12),
                    AppTheme.background.opacity(0.88),
                    AppTheme.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            HStack(spacing: 8) {
                Image(systemName: page.icon)
                    .font(.caption.weight(.bold))
                Text(featureLabel)
                    .font(.caption.weight(.bold))
                    .tracking(0.6)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Capsule().fill(page.accent.opacity(0.85)))
            .padding(.bottom, AppTheme.Spacing.lg)
        }
        .frame(height: heroHeight - topInset)
        .clipped()
    }

    private var contentSection: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            IconBadge(icon: page.icon, colors: [page.accent, page.accent.opacity(0.55)], size: 56)

            Text(page.title)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.primaryText)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.85)

            Text(page.subtitle)
                .font(.body)
                .foregroundStyle(AppTheme.secondaryText)
                .multilineTextAlignment(.center)
                .lineSpacing(5)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, AppTheme.Spacing.sm)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, AppTheme.Spacing.lg)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var featureLabel: String {
        switch page.id {
        case 0: return "MOVIE TRIVIA"
        case 1: return "GAME MODES"
        default: return "PROGRESS"
        }
    }
}

struct OnboardingModuleContainer: View {
    @State private var presenter: OnboardingPresenter

    init(onComplete: @escaping () -> Void) {
        _presenter = State(wrappedValue: OnboardingModuleBuilder.build(onComplete: onComplete))
    }

    var body: some View {
        OnboardingView(presenter: presenter)
    }
}
