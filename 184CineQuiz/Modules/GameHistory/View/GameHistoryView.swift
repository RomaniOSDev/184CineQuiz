import SwiftUI

struct GameHistoryView: View {
    @Bindable var presenter: GameHistoryPresenter

    var body: some View {
        Group {
            if presenter.records.isEmpty {
                EmptyStateView(
                    title: "No History",
                    message: "Complete a quiz to see your game history here.",
                    icon: "clock.arrow.circlepath"
                )
            } else {
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: AppTheme.Spacing.sm) {
                        ForEach(presenter.records) { record in
                            VStack(spacing: AppTheme.Spacing.sm) {
                                HistoryRowCell(
                                    mode: record.modeTitle,
                                    date: record.date.formattedShort,
                                    score: record.score,
                                    total: record.total,
                                    isExpanded: presenter.expandedID == record.id,
                                    action: { presenter.toggle(record.id) }
                                )
                                if presenter.expandedID == record.id {
                                    ForEach(Array(presenter.details(for: record).enumerated()), id: \.offset) { _, item in
                                        ResultQuestionCell(
                                            question: item.0.question,
                                            correctAnswer: item.0.options[item.0.correctOptionIndex],
                                            isCorrect: item.1,
                                            isExpanded: false,
                                            action: {}
                                        )
                                    }
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .screenBackground()
        .navigationTitle("Game History")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { presenter.viewDidLoad() }
    }
}
