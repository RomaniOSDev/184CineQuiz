import SwiftUI

struct QuestionCreateView: View {
    @Bindable var presenter: QuestionCreatePresenter
    private let optionLetters = ["A", "B", "C", "D"]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                questionField
                optionsSection
                correctAnswerSection
                categoryPicker
                hintField
                difficultyPicker
                actionButtons
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle(presenter.isEditing ? "Edit Question" : "New Question")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: errorBinding) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(presenter.errorMessage)
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { !presenter.errorMessage.isEmpty },
            set: { if !$0 { presenter.errorMessage = "" } }
        )
    }

    private var questionField: some View {
        FormSectionCard(title: "Question") {
            TextEditor(text: $presenter.formData.question)
                .frame(minHeight: 100)
                .scrollContentBackground(.hidden)
                .inputFieldStyle()
        }
    }

    private var optionsSection: some View {
        FormSectionCard(title: "Answer Options") {
            ForEach(0..<4, id: \.self) { index in
                HStack(spacing: AppTheme.Spacing.sm) {
                    Text(optionLetters[index])
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                        .frame(width: 32, height: 32)
                        .background(AppTheme.accent)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    TextField("Option \(optionLetters[index])", text: $presenter.formData.options[index])
                        .inputFieldStyle()
                }
            }
        }
    }

    private var correctAnswerSection: some View {
        FormSectionCard(title: "Correct Answer") {
            Picker("Correct Answer", selection: $presenter.formData.correctOptionIndex) {
                ForEach(0..<4, id: \.self) { index in
                    Text("Option \(optionLetters[index])").tag(index)
                }
            }
            .pickerStyle(.segmented)
        }
    }

    private var categoryPicker: some View {
        FormSectionCard(title: "Category") {
            Picker("Category", selection: $presenter.formData.category) {
                ForEach(QuestionCategory.allCases, id: \.self) { category in
                    Text(category.rawValue).tag(category)
                }
            }
            .pickerStyle(.menu)
            .tint(AppTheme.accent)
        }
    }

    private var hintField: some View {
        FormSectionCard(title: "Hint (Emoji, optional)") {
            TextField("e.g. 🎬🍿", text: $presenter.formData.hint)
                .inputFieldStyle()
        }
    }

    private var difficultyPicker: some View {
        FormSectionCard(title: "Difficulty") {
            Picker("Difficulty", selection: $presenter.formData.difficulty) {
                ForEach(Difficulty.allCases, id: \.self) { difficulty in
                    Text(difficulty.rawValue).tag(difficulty)
                }
            }
            .pickerStyle(.segmented)
        }
    }

    private var actionButtons: some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            PrimaryButton(title: "Save", icon: "checkmark", action: presenter.didTapSave)
                .opacity(presenter.isSaveEnabled ? 1 : 0.5)
                .disabled(!presenter.isSaveEnabled)
            SecondaryButton(title: "Cancel", icon: "xmark", action: presenter.didTapCancel)
        }
    }
}
