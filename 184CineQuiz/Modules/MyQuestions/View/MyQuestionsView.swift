import SwiftUI

struct MyQuestionsView: View {
    @Bindable var presenter: MyQuestionsPresenter

    var body: some View {
        VStack(spacing: 0) {
            sourcePicker
            categoryFilter
            content
        }
        .screenBackground()
        .navigationTitle("Questions")
        .searchable(text: $presenter.searchText, prompt: "Search questions")
        .onChange(of: presenter.searchText) { _, _ in presenter.reload() }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: presenter.didTapAdd) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(AppTheme.accent)
                }
                .disabled(!presenter.showOnlyMine)
            }
        }
        .onAppear { presenter.reload() }
    }

    @ViewBuilder
    private var content: some View {
        if presenter.questions.isEmpty && presenter.searchText.isEmpty && presenter.selectedCategory == nil {
            if presenter.showOnlyMine {
                EmptyStateView(
                    title: "No Questions Yet",
                    message: "You don't have any questions. Create your first one!",
                    icon: "pencil.and.list.clipboard",
                    actionTitle: "Create Question",
                    action: presenter.didTapAdd
                )
            } else {
                EmptyStateView(
                    title: "No Questions Found",
                    message: "Try a different search or category.",
                    icon: "magnifyingglass"
                )
            }
        } else {
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: AppTheme.Spacing.sm) {
                    ForEach(presenter.questions) { question in
                        QuestionListCell(
                            question: question,
                            isFavorite: presenter.isFavorite(question.id),
                            showDate: question.createdByUser,
                            onFavorite: { presenter.didTapToggleFavorite(question) },
                            onTap: question.createdByUser ? { presenter.didSelectQuestion(question) } : nil
                        )
                    }
                }
                .padding()
            }
        }
    }

    private var sourcePicker: some View {
        Picker("Source", selection: $presenter.showOnlyMine) {
            Text("My Questions").tag(true)
            Text("All Questions").tag(false)
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
        .padding(.top, 8)
        .onChange(of: presenter.showOnlyMine) { _, _ in presenter.reload() }
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChipCell(title: "All", isSelected: presenter.selectedCategory == nil) {
                    presenter.filterQuestions(by: nil)
                }
                ForEach(QuestionCategory.allCases, id: \.self) { category in
                    FilterChipCell(title: category.rawValue, isSelected: presenter.selectedCategory == category) {
                        presenter.filterQuestions(by: category)
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
    }
}
