import SwiftUI

struct PrimaryButton: View {
    let title: String
    var icon: String?
    var color: Color = AppTheme.accent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon { Image(systemName: icon) }
                Text(title)
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background {
                DepthButtonBackground(colors: [color, color.opacity(0.72)])
            }
        }
        .accessibilityLabel(title)
    }
}

struct SecondaryButton: View {
    let title: String
    var icon: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon { Image(systemName: icon) }
                Text(title)
            }
            .font(.headline)
            .foregroundStyle(AppTheme.primaryText)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background {
                DepthCardBackground(radius: AppTheme.Radius.md, elevated: false)
            }
        }
        .accessibilityLabel(title)
    }
}

struct CategoryTagView: View {
    let category: QuestionCategory

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: category.icon)
            Text(category.rawValue)
        }
        .font(.caption2.weight(.semibold))
        .foregroundStyle(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background {
            Capsule()
                .fill(AppTheme.accentGradient)
                .overlay { Capsule().strokeBorder(Color.white.opacity(0.15), lineWidth: 0.5) }
        }
        .accessibilityLabel("Category: \(category.rawValue)")
    }
}

struct StarRatingView: View {
    let count: Int
    let max: Int

    init(difficulty: Difficulty) {
        self.count = difficulty.starCount
        self.max = 3
    }

    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<max, id: \.self) { index in
                Image(systemName: index < count ? "star.fill" : "star")
                    .foregroundStyle(index < count ? AppTheme.warning : AppTheme.secondaryText.opacity(0.35))
                    .font(.caption2)
            }
        }
        .accessibilityLabel("Difficulty: \(count) of \(max) stars")
    }
}

struct EmptyStateView: View {
    let title: String
    let message: String
    var icon: String = "film.stack"
    var actionTitle: String?
    var action: (() -> Void)?

    var body: some View {
        VStack(spacing: AppTheme.Spacing.lg) {
            ZStack {
                Circle()
                    .fill(AppTheme.gradient([AppTheme.accent.opacity(0.2), AppTheme.accent.opacity(0.06)], start: .topLeading, end: .bottomTrailing))
                    .frame(width: 100, height: 100)
                Circle()
                    .strokeBorder(AppTheme.accent.opacity(0.28), lineWidth: 1)
                    .frame(width: 100, height: 100)
                Image(systemName: icon)
                    .font(.system(size: 40))
                    .foregroundStyle(AppTheme.accent)
            }
            .accentGlow(AppTheme.accent, intensity: 0.12)
            VStack(spacing: 8) {
                Text(title)
                    .font(.title2.bold())
                    .foregroundStyle(AppTheme.primaryText)
                Text(message)
                    .font(.body)
                    .foregroundStyle(AppTheme.secondaryText)
                    .multilineTextAlignment(.center)
            }
            if let actionTitle, let action {
                PrimaryButton(title: actionTitle, icon: "plus", action: action)
                    .padding(.horizontal, 40)
            }
        }
        .padding(AppTheme.Spacing.lg)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmojiHintView: View {
    let hint: String

    var body: some View {
        HStack(spacing: AppTheme.Spacing.sm) {
            Image(systemName: "lightbulb.fill")
                .foregroundStyle(AppTheme.warning)
            Text(hint)
                .font(.system(size: 36))
        }
        .padding()
        .frame(maxWidth: .infinity)
        .depthCard(radius: AppTheme.Radius.md)
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                .strokeBorder(AppTheme.warning.opacity(0.35), lineWidth: 1)
        }
        .accessibilityLabel("Hint: \(hint)")
    }
}

struct QuestionCardView: View {
    let question: Question
    var showDate: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(question.question)
                .font(.headline)
                .foregroundStyle(AppTheme.primaryText)
                .lineLimit(3)
            HStack {
                CategoryTagView(category: question.category)
                StarRatingView(difficulty: question.difficulty)
                Spacer()
                if showDate {
                    Text(question.createdAt.formattedShort)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }
        }
        .depthCard()
    }
}

struct OptionButtonView: View {
    let letter: String
    let text: String
    let state: OptionState
    let isEnabled: Bool
    let action: () -> Void

    enum OptionState {
        case normal, correct, wrong, revealed
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Text(letter)
                    .font(.headline.bold())
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(letterGradient)
                    }
                Text(text)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(AppTheme.primaryText)
                Spacer()
                if state == .correct {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(AppTheme.success)
                } else if state == .wrong {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(AppTheme.error)
                }
            }
            .padding(14)
            .background {
                RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                    .fill(backgroundFill)
                    .overlay {
                        RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                            .fill(AppTheme.topShine.opacity(state == .normal ? 1 : 0))
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: AppTheme.Radius.md, style: .continuous)
                            .strokeBorder(borderColor, lineWidth: state == .normal ? 1 : 2)
                    }
            }
        }
        .disabled(!isEnabled)
        .animation(.easeInOut(duration: 0.2), value: state)
        .accessibilityLabel("Option \(letter): \(text)")
    }

    private var backgroundFill: AnyShapeStyle {
        switch state {
        case .normal: return AnyShapeStyle(Color.white.opacity(0.06))
        case .correct, .revealed: return AnyShapeStyle(AppTheme.success.opacity(0.14))
        case .wrong: return AnyShapeStyle(AppTheme.error.opacity(0.14))
        }
    }

    private var borderColor: Color {
        switch state {
        case .normal: return AppTheme.cardBorder
        case .correct, .revealed: return AppTheme.success
        case .wrong: return AppTheme.error
        }
    }

    private var letterGradient: LinearGradient {
        switch state {
        case .normal: return AppTheme.gradient([AppTheme.accent, AppTheme.accent.opacity(0.7)])
        case .correct, .revealed: return AppTheme.successGradient
        case .wrong: return AppTheme.gradient([AppTheme.error, AppTheme.error.opacity(0.7)])
        }
    }
}

struct ProgressCircleView: View {
    let progress: Double
    let color: Color
    @State private var animatedProgress: Double = 0

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: 14)
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(color, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int(progress * 100))%")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.primaryText)
        }
        .frame(width: 140, height: 140)
        .accentGlow(color, intensity: 0.12)
        .onAppear { animatedProgress = progress }
        .accessibilityLabel("Progress: \(Int(progress * 100)) percent")
    }
}

struct QuizProgressBar: View {
    let current: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Question \(current)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.accent)
                Text("of \(total)")
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
                Spacer()
                Text("\(Int(Double(current) / Double(max(total, 1)) * 100))%")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.secondaryText)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.08))
                    Capsule()
                        .fill(AppTheme.accentGradient)
                        .frame(width: geo.size.width * CGFloat(current) / CGFloat(max(total, 1)))
                }
            }
            .frame(height: 8)
        }
        .depthCard(padding: 12, radius: AppTheme.Radius.sm)
        .accessibilityLabel("Question \(current) of \(total)")
    }
}

struct QuizHUDPill: View {
    let icon: String
    let text: String
    var color: Color = AppTheme.accent

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
            Text(text).monospacedDigit()
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(color)
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background {
            Capsule()
                .fill(color.opacity(0.12))
                .overlay { Capsule().strokeBorder(color.opacity(0.28), lineWidth: 1) }
        }
    }
}
