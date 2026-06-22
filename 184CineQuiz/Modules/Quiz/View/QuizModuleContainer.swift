import SwiftUI

struct QuizModuleContainer: View {
    @State private var presenter: QuizPresenter

    init(appRouter: AppRouter, questions: [Question], mode: QuizMode) {
        _presenter = State(
            wrappedValue: QuizModuleBuilder.build(
                appRouter: appRouter,
                questions: questions,
                mode: mode
            )
        )
    }

    var body: some View {
        QuizView(presenter: presenter)
    }
}
