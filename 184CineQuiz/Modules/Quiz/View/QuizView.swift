import SwiftUI

struct QuizView: View {
    @Bindable var presenter: QuizPresenter
    private let letters = ["A", "B", "C", "D"]

    var body: some View {
        ZStack {
            mainContent
            if presenter.showPassPhoneOverlay {
                passPhoneOverlay
            }
        }
        .screenBackground()
        .navigationTitle(presenter.navigationTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(presenter.isAnswerLocked || presenter.showPassPhoneOverlay)
        .animation(.easeInOut, value: presenter.showHint)
        .animation(.easeInOut, value: presenter.selectedIndex)
        .onDisappear { presenter.cleanup() }
    }

    private var mainContent: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: AppTheme.Spacing.lg) {
                if presenter.friendSetup != nil { friendBanner }
                hudRow
                QuizProgressBar(current: presenter.progress.current, total: presenter.progress.total)
                if let question = presenter.currentQuestion {
                    questionCard(question)
                    if presenter.showHint, let hint = question.hint {
                        EmojiHintView(hint: hint)
                            .transition(.scale.combined(with: .opacity))
                    }
                    optionsSection(question)
                }
            }
            .padding()
        }
    }

    private var passPhoneOverlay: some View {
        ZStack {
            AppTheme.background.opacity(0.97).ignoresSafeArea()
            VStack(spacing: AppTheme.Spacing.lg) {
                IconBadge(icon: "iphone.and.arrow.forward", colors: [AppTheme.success, AppTheme.success.opacity(0.5)], size: 80)
                Text("Pass the Phone")
                    .font(.title.bold())
                    .foregroundStyle(AppTheme.primaryText)
                Text("\(presenter.passPhonePlayerName)'s turn")
                    .font(.title2)
                    .foregroundStyle(AppTheme.accent)
                Text("Hand the device to the next player")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                PrimaryButton(title: "Ready", icon: "checkmark", color: AppTheme.success, action: presenter.dismissPassPhone)
                    .padding(.horizontal, 40)
            }
            .padding()
        }
    }

    private var friendBanner: some View {
        HStack(spacing: AppTheme.Spacing.md) {
            IconBadge(icon: "person.2.fill", colors: [AppTheme.success, AppTheme.success.opacity(0.5)], size: 38)
            VStack(alignment: .leading, spacing: 2) {
                if let name = presenter.currentPlayerName {
                    Text("\(name)'s turn")
                        .font(.headline)
                        .foregroundStyle(AppTheme.success)
                }
                if let setup = presenter.friendSetup {
                    Text(setup.style.rawValue)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
            Spacer()
            if let setup = presenter.friendSetup {
                HStack(spacing: 8) {
                    ForEach(setup.playerNames.indices, id: \.self) { i in
                        VStack(spacing: 2) {
                            Text("P\(i + 1)")
                                .font(.caption2)
                                .foregroundStyle(AppTheme.secondaryText)
                            Text("\(presenter.friendScores[i])")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(i == presenter.friendPlayerIndex ? AppTheme.success : AppTheme.primaryText)
                        }
                    }
                }
            }
        }
        .depthCard(padding: 14)
    }

    private var hudRow: some View {
        HStack {
            QuizHUDPill(icon: "star.fill", text: "\(presenter.score)", color: AppTheme.success)
            Spacer()
            if presenter.timeRemaining > 0 || !presenter.isAnswerLocked {
                TimerView(seconds: presenter.timeRemaining)
            }
        }
    }

    private func questionCard(_ question: Question) -> some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            HStack {
                CategoryTagView(category: question.category)
                StarRatingView(difficulty: question.difficulty)
                Spacer()
            }
            Text(question.question)
                .font(.title3.weight(.semibold))
                .foregroundStyle(AppTheme.primaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .elevatedCard()
    }

    private func optionsSection(_ question: Question) -> some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
                OptionButtonView(
                    letter: letters[index],
                    text: option,
                    state: presenter.optionState(for: index),
                    isEnabled: !presenter.isAnswerLocked && !presenter.showPassPhoneOverlay
                ) {
                    presenter.didSelectOption(at: index)
                }
            }
        }
    }
}

struct TimerView: View {
    let seconds: Int

    var body: some View {
        QuizHUDPill(
            icon: "timer",
            text: seconds > 0 ? "\(seconds)s" : "—",
            color: seconds <= 5 && seconds > 0 ? AppTheme.error : AppTheme.accent
        )
        .accessibilityLabel(seconds > 0 ? "Time remaining: \(seconds) seconds" : "Timer off")
    }
}
