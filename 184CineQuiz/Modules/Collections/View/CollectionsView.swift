import SwiftUI

struct CollectionsView: View {
    @Bindable var presenter: CollectionsPresenter

    var body: some View {
        Group {
            if presenter.collections.isEmpty {
                EmptyStateView(
                    title: "No Collections",
                    message: "Group your questions into custom packs.",
                    icon: "folder.badge.plus",
                    actionTitle: "Create Collection",
                    action: presenter.didTapAdd
                )
            } else {
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: AppTheme.Spacing.sm) {
                        ForEach(presenter.collections) { collection in
                            CollectionRowCell(
                                name: collection.name,
                                questionCount: collection.questionIDs.count,
                                onPlay: { presenter.didTapPlay(collection) },
                                onEdit: { presenter.didTapEdit(collection) }
                            )
                        }
                    }
                    .padding()
                }
            }
        }
        .screenBackground()
        .navigationTitle("Collections")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: presenter.didTapAdd) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(AppTheme.accent)
                }
            }
        }
        .onAppear { presenter.reload() }
        .sheet(isPresented: $presenter.showEditor) {
            collectionEditor
        }
    }

    private var collectionEditor: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: AppTheme.Spacing.lg) {
                    FormSectionCard(title: "Name") {
                        TextField("Collection name", text: $presenter.editorName)
                            .inputFieldStyle()
                    }
                    FormSectionCard(title: "Select Questions") {
                        if presenter.userQuestions.isEmpty {
                            Text("Create questions first in My Questions.")
                                .foregroundStyle(AppTheme.secondaryText)
                        } else {
                            ForEach(presenter.userQuestions) { question in
                                Button {
                                    presenter.toggleQuestion(question.id)
                                } label: {
                                    HStack {
                                        Text(question.question)
                                            .lineLimit(2)
                                            .foregroundStyle(AppTheme.primaryText)
                                            .multilineTextAlignment(.leading)
                                        Spacer()
                                        Image(systemName: presenter.selectedQuestionIDs.contains(question.id) ? "checkmark.circle.fill" : "circle")
                                            .foregroundStyle(presenter.selectedQuestionIDs.contains(question.id) ? AppTheme.success : AppTheme.secondaryText)
                                    }
                                    .padding(.vertical, 6)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .screenBackground()
            .navigationTitle(presenter.editingCollection == nil ? "New Collection" : "Edit Collection")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { presenter.showEditor = false } }
                ToolbarItem(placement: .confirmationAction) { Button("Save") { presenter.saveEditor() }.bold() }
            }
        }
        .preferredColorScheme(.dark)
    }
}
