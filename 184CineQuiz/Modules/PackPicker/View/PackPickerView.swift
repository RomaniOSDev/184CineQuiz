import SwiftUI

struct PackPickerView: View {
    @Bindable var presenter: PackPickerPresenter

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.sm) {
                ForEach(presenter.packs) { pack in
                    PackRowCell(
                        name: pack.name,
                        description: pack.description,
                        questionCount: pack.questionCount,
                        action: { presenter.didSelectPack(pack) }
                    )
                }
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle("Question Packs")
        .navigationBarTitleDisplayMode(.inline)
    }
}
