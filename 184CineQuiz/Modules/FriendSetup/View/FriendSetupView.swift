import SwiftUI

struct FriendSetupView: View {
    @Bindable var presenter: FriendSetupPresenter

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: AppTheme.Spacing.lg) {
                FormSectionCard(title: "Game Style") {
                    Picker("Style", selection: $presenter.style) {
                        ForEach(FriendGameSetup.Style.allCases, id: \.self) { style in
                            Text(style.rawValue).tag(style)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                FormSectionCard(title: "Players") {
                    Stepper("Players: \(presenter.playerCount)", value: $presenter.playerCount, in: 2...4)
                        .onChange(of: presenter.playerCount) { _, newValue in
                            presenter.updatePlayerCount(newValue)
                        }
                    ForEach(0..<presenter.playerNames.count, id: \.self) { index in
                        HStack(spacing: AppTheme.Spacing.sm) {
                            Circle()
                                .fill(AppTheme.accent.opacity(0.2))
                                .frame(width: 28, height: 28)
                                .overlay(Text("\(index + 1)").font(.caption.weight(.bold)).foregroundStyle(AppTheme.accent))
                            TextField("Player \(index + 1)", text: $presenter.playerNames[index])
                                .inputFieldStyle()
                        }
                    }
                }

                FormSectionCard(title: "Questions") {
                    Stepper("Per player: \(presenter.questionsPerPlayer)", value: $presenter.questionsPerPlayer, in: 3...10)
                    HStack {
                        StatTileCell(
                            icon: "list.number",
                            title: "Total",
                            value: "\(presenter.playerCount * presenter.questionsPerPlayer)",
                            color: AppTheme.success
                        )
                    }
                }

                PrimaryButton(title: "Start Game", icon: "play.fill", color: AppTheme.success, action: presenter.didTapStart)
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle("Play with Friends")
        .navigationBarTitleDisplayMode(.inline)
    }
}
