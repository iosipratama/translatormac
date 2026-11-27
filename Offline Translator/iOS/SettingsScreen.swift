//
//  SettingsScreen.swift
//  TranslatorMac
//

import SwiftData
import SwiftUI

/// Settings: the plan, how translation behaves, the voice, languages,
/// history, and the fine print. Every change applies at once.
struct SettingsScreen: View {
    var model: TranslationModel
    var inventory: LanguageInventory

    @Environment(\.modelContext) private var modelContext
    @Environment(PurchaseStore.self) private var purchases

    @AppStorage(SettingsKey.liveTranslate) private var translatesAsYouType = true
    @AppStorage(SettingsKey.showPronunciation) private var showsPronunciation = true
    @AppStorage(SettingsKey.autoSpeakVoice) private var speaksAfterVoice = true
    @AppStorage(SettingsKey.speechRate) private var speechRate = 0.45
    @AppStorage(SettingsKey.keepHistory) private var keepsHistory = true
    @AppStorage(SettingsKey.translationQuality) private var quality: TranslationQuality = .fast

    @Query(filter: #Predicate<TranslationHistory> { !$0.isSaved })
    private var recent: [TranslationHistory]

    @State private var isConfirmingClear = false
    @State private var isRestoring = false
    @State private var sampleSpeaker = TranslationSpeaker()
    /// Whether this iPhone can use Apple Intelligence for translation. The
    /// quality choice only exists when it can. It's hidden, not explained,
    /// when Apple Intelligence is turned off: that was the person's choice,
    /// and Fast works fully offline. While its models are still downloading
    /// it's hidden too, and appears on its own once they're ready.
    @State private var isBestAvailable = TranslationQuality.isBestAvailable
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        Form {
            PlanSection()

            Section {
                Group {
                    Toggle("Translate as you type", isOn: $translatesAsYouType)
                    Toggle("Show pronunciation", isOn: $showsPronunciation)
                    Toggle("Read translations aloud after you speak", isOn: $speaksAfterVoice)
                }
                .tint(.green)
                if isBestAvailable {
                    if TranslationQuality.isUnlocked {
                        Picker("Quality", selection: $quality) {
                            ForEach(TranslationQuality.allCases) { quality in
                                Text(quality.title).tag(quality)
                            }
                        }
                        .pickerStyle(.menu)
                    } else {
                        // Best quality is a Pro feature: Fast, with a tag.
                        LabeledContent("Quality") {
                            HStack(spacing: 8) {
                                Text(TranslationQuality.fast.title)
                                ProTag(feature: "Best quality")
                            }
                        }
                    }
                }
            } header: {
                Text("Translation")
            } footer: {
                if isBestAvailable {
                    Text(qualityNote)
                }
            }

            Section("Voice") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Speaking speed")
                    Slider(value: $speechRate, in: 0...1) {
                        Text("Speaking speed")
                    } minimumValueLabel: {
                        Text("Slow")
                    } maximumValueLabel: {
                        // Its own key: languages word a fast voice differently
                        // from the Fast translation quality.
                        Text(String(localized: "SpeakingSpeed.Fast", defaultValue: "Fast", comment: "Settings › Fast end of the speaking speed slider."))
                    } onEditingChanged: { isEditing in
                        if !isEditing { playSample() }
                    }
                    .font(.subheadline)
                    .foregroundStyle(.textMuted)
                    .tint(Color.accent)
                }
                .padding(.vertical, 4)
            }

            Section("Languages") {
                NavigationLink(value: AppRoute.languages) {
                    LabeledContent("Languages") {
                        if !inventory.isLoading {
                            Text("\(inventory.entries.count(where: \.isInstalled)) downloaded")
                        }
                    }
                }
            }

            Section {
                Toggle("Keep history", isOn: $keepsHistory)
                    .tint(.green)
                Button("Clear History", role: .destructive) {
                    isConfirmingClear = true
                }
                .tint(.red)
                .disabled(recent.isEmpty)
            } header: {
                Text("History")
            } footer: {
                Text(historyNote)
            }

            #if DEBUG
            Section {
                NavigationLink(value: AppRoute.debug) {
                    Label("Debug", systemImage: "ladybug")
                        .foregroundStyle(.textPrimary)
                }
            } footer: {
                Text("Only in debug builds.")
            }
            #endif

            Section {
                Button {
                    restore()
                } label: {
                    HStack {
                        Text("Restore Purchases")
                            .foregroundStyle(.textPrimary)
                        Spacer()
                        if isRestoring {
                            ProgressView()
                        }
                    }
                }
                .disabled(isRestoring)
                Link(destination: AppLinks.privacyPolicy) {
                    linkRow("Privacy Policy")
                }
                Link(destination: AppLinks.termsOfUse) {
                    linkRow("Terms of Use")
                }
            } footer: {
                VStack(alignment: .leading, spacing: 8) {
                    if let message = purchases.statusMessage {
                        Text(message)
                    }
                    Text("Version \(Self.version) · Everything runs on this iPhone.")
                }
            }
        }
        .listRowBackground(Color.surface)
        .scrollContentBackground(.hidden)
        .background(.canvas)
        .navigationTitle("Settings")
        .toolbarTitleDisplayMode(.large)
        .onOpenURL(prefersInApp: true)
        .confirmationDialog("Clear all history?", isPresented: $isConfirmingClear, titleVisibility: .visible) {
            Button("Clear History", role: .destructive) {
                model.historyWillClear()
                HistoryStore(context: modelContext).clearRecent()
            }
        } message: {
            Text("This removes every translation in Recent. Saved translations are kept.")
        }
        .onChange(of: scenePhase) { _, phase in
            // Apple Intelligence may have been turned on or off meanwhile.
            if phase == .active { isBestAvailable = TranslationQuality.isBestAvailable }
        }
        .onAppear {
            isBestAvailable = TranslationQuality.isBestAvailable
        }
        .onChange(of: quality) {
            Task { await inventory.reload() }
        }
        .task {
            await inventory.refresh()
        }
    }

    // MARK: - Notes

    private var qualityNote: String {
        guard TranslationQuality.isUnlocked else {
            return String(localized: "Best quality uses Apple Intelligence for more natural translations, still offline. Included with Pro.")
        }
        switch quality {
        case .fast:
            return String(localized: "Uses the languages downloaded to this iPhone. Quick enough to translate as you type.")
        case .best:
            return String(localized: "Uses Apple Intelligence for more natural translations in every language, with nothing to download. Each one takes a moment longer. Still works offline.")
        }
    }

    private var historyNote: LocalizedStringKey {
        // With history off, describing what's kept would be untrue.
        guard keepsHistory else { return "New translations aren’t added to Recent. Saved items still work." }
        return "Keeps your translations on this iPhone until you clear them. Saved translations are never deleted automatically."
    }

    private static var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }

    // MARK: - Actions

    private func linkRow(_ title: LocalizedStringKey) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.textPrimary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.textFaint)
                .accessibilityHidden(true)
        }
    }

    private func restore() {
        isRestoring = true
        Task {
            await purchases.restorePurchases()
            isRestoring = false
        }
    }

    /// A line in the iPhone's own language, so the new speed can be heard.
    private func playSample() {
        sampleSpeaker.speak(
            String(localized: "This is how translations will sound."),
            in: Locale.current.language
        )
    }
}
