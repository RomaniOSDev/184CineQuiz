import SwiftUI
import UniformTypeIdentifiers

struct SettingsView: View {
    @Bindable var presenter: SettingsPresenter
    @State private var showExporter = false
    @State private var showImporter = false
    @State private var exportDocument: ExportDocument?

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: AppTheme.Spacing.lg) {
                SettingsGroupCard(title: "Timer") {
                    SettingsToggleRow(icon: "timer", title: "Enable Timer", isOn: $presenter.settings.timerEnabled, onChange: presenter.save)
                    if presenter.settings.timerEnabled {
                        Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundStyle(AppTheme.accent)
                                .frame(width: 24)
                                .padding(.leading, AppTheme.Spacing.md)
                            Picker("Duration", selection: $presenter.settings.timerDuration) {
                                ForEach(TimerDurationOption.allCases) { option in
                                    Text(option.label).tag(option.rawValue)
                                }
                            }
                            .padding(.trailing, AppTheme.Spacing.md)
                            .onChange(of: presenter.settings.timerDuration) { _, _ in presenter.save() }
                        }
                        .padding(.vertical, 12)
                    }
                }

                SettingsGroupCard(title: "Gameplay") {
                    SettingsToggleRow(icon: "lightbulb.fill", title: "Show Hints", isOn: $presenter.settings.hintsEnabled, onChange: presenter.save)
                    Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                    SettingsToggleRow(icon: "speaker.wave.2.fill", title: "Sound Effects", isOn: $presenter.settings.soundEnabled, onChange: presenter.save)
                    Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                    SettingsToggleRow(icon: "iphone.radiowaves.left.and.right", title: "Haptic Feedback", isOn: $presenter.settings.hapticsEnabled, onChange: presenter.save)
                }

                SettingsGroupCard(title: "Data") {
                    SettingsActionRow(icon: "square.and.arrow.up", title: "Export My Questions", subtitle: "Save as JSON file", action: {
                        if let data = presenter.exportData() {
                            exportDocument = ExportDocument(data: data)
                            showExporter = true
                        }
                    })
                    Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                    SettingsActionRow(icon: "square.and.arrow.down", title: "Import Questions", subtitle: "Load from JSON file", action: { showImporter = true })
                }

                SettingsGroupCard(title: "App") {
                    SettingsActionRow(icon: "star.fill", title: "Rate Us", subtitle: "Enjoying the app? Leave a review", action: presenter.didTapRateApp)
                    Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                    SettingsActionRow(icon: "hand.raised.fill", title: "Privacy Policy", action: presenter.didTapPrivacyPolicy)
                    Divider().overlay(AppTheme.cardBorder).padding(.horizontal)
                    SettingsActionRow(icon: "doc.text.fill", title: "Terms of Use", action: presenter.didTapTermsOfUse)
                }
            }
            .padding()
        }
        .screenBackground()
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { presenter.viewDidLoad() }
        .fileExporter(isPresented: $showExporter, document: exportDocument, contentType: .json, defaultFilename: "my_questions") { _ in }
        .fileImporter(isPresented: $showImporter, allowedContentTypes: [.json]) { result in
            if case .success(let url) = result, let data = try? Data(contentsOf: url) {
                presenter.importData(data)
            }
        }
        .alert("Import", isPresented: $presenter.showImportSuccess) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(presenter.importMessage)
        }
    }
}

struct ExportDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.json] }
    var data: Data
    init(data: Data) { self.data = data }
    init(configuration: ReadConfiguration) throws {
        data = configuration.file.regularFileContents ?? Data()
    }
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}
