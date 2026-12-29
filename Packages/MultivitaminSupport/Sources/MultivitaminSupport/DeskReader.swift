import MultivitaminCatalog
import PhotosUI
import SwiftUI
import UniformTypeIdentifiers

/// Every kit supplies a working desk. The examples use the same records and
/// can be opened alongside it without changing which app owns the action.
public struct DeskReader<Desk: View>: View {
    let name: String
    let host: MegaAppID
    let symbol: String
    let lessons: [Lesson]
    let desk: Desk
    @State private var selection: String?
    @State private var query = ""
    @State private var importing = false
    @State private var incoming: DeskHandoff?
    @State private var failure: String?

    public init(_ name: String, host: MegaAppID, systemImage: String, lessons: [Lesson],
                @ViewBuilder desk: () -> Desk) {
        self.name = name
        self.host = host
        self.symbol = systemImage
        self.lessons = lessons
        self.desk = desk()
    }

    private var sections: [String] {
        Set(matches.map(\.feature)).sorted()
    }

    private var matches: [Lesson] {
        if query.isEmpty { return lessons }
        return lessons.filter { lesson in
            [lesson.id, lesson.setting, lesson.title, lesson.feature, lesson.idiom, lesson.story]
                .contains { $0.localizedStandardContains(query) }
        }
    }

    public var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                NavigationLink(value: "desk") {
                    Label("Open \(name)", systemImage: symbol).font(.headline)
                }
                .accessibilityIdentifier("open-desk")
                ForEach(sections, id: \.self) { section in
                    Section(section) {
                        ForEach(matches.filter { $0.feature == section }) { lesson in
                            NavigationLink(value: lesson.id) {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(lesson.title)
                                    Text(lesson.setting).font(.caption).foregroundStyle(.secondary)
                                }
                            }
                            .accessibilityIdentifier(lesson.id)
                        }
                    }
                }
            }
            .navigationTitle(name)
            .searchable(text: $query, prompt: "Search \(lessons.count) examples")
            .toolbar {
                Button("Import handoff", systemImage: "tray.and.arrow.down") { importing = true }
            }
        } detail: {
            if let lesson = lessons.first(where: { $0.id == selection }) {
                LessonPage(lesson: lesson).id(lesson.id)
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        Label(name, systemImage: symbol)
                            .font(.system(.largeTitle, design: .serif, weight: .semibold))
                            .foregroundStyle(Color.accentColor)
                        if let incoming {
                            GroupBox("Incoming \(incoming.kind.rawValue) · review before use") {
                                LabeledContent("Reference", value: incoming.reference)
                                ForEach(incoming.fields.keys.sorted(), id: \.self) { key in
                                    LabeledContent(key, value: incoming.fields[key] ?? "")
                                }
                                Button("Dismiss") { self.incoming = nil }
                            }
                        }
                        desk
                    }
                    .frame(maxWidth: 720, alignment: .leading)
                    .padding(24)
                    .frame(maxWidth: .infinity)
                }
                .navigationTitle("Desk")
            }
        }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.json]) { result in
            do {
                let url = try result.get()
                let access = url.startAccessingSecurityScopedResource()
                defer { if access { url.stopAccessingSecurityScopedResource() } }
                let message = try JSONDecoder().decode(DeskHandoff.self, from: Data(contentsOf: url))
                try message.validate(for: host)
                incoming = message
                selection = "desk"
            } catch {
                failure = error.localizedDescription
            }
        }
        .alert("Cannot import handoff", isPresented: Binding(
            get: { failure != nil }, set: { if !$0 { failure = nil } }
        )) {
            Button("OK") { failure = nil }
        } message: { Text(failure ?? "") }
    }
}

private struct LessonPage: View {
    let lesson: Lesson
    @State private var text = ""
    @State private var photos: [PhotosPickerItem] = []
    @State private var output = ""
    @State private var errorText: String?
    @State private var running = false
    @State private var removing = false
    @State private var confirming = false
    @State private var request = ""
    @State private var presentingRequest = false
    @State private var pending: CheckedContinuation<Bool, Never>?

    private func review(_ action: String) async -> Bool {
        guard !Task.isCancelled, pending == nil else { return false }
        return await withCheckedContinuation { continuation in
            request = action
            pending = continuation
            presentingRequest = true
        }
    }

    private func decide(_ answer: Bool) {
        let continuation = pending
        pending = nil
        continuation?.resume(returning: answer)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(lesson.feature.uppercased())
                    .font(.caption.monospaced().bold()).foregroundStyle(.secondary)
                Text(lesson.title).font(.system(.largeTitle, design: .serif))
                Label(lesson.setting, systemImage: "mappin.and.ellipse").foregroundStyle(.secondary)
                Text(lesson.story).font(.body).lineSpacing(3)
                Divider()
                Label(lesson.idiom, systemImage: "chevron.left.forwardslash.chevron.right")
                    .font(.callout.monospaced()).textSelection(.enabled)
                if let detail = lesson.detail { detail() }
                if !lesson.inputTitle.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(lesson.inputTitle).font(.subheadline.bold()).accessibilityHidden(true)
                        TextField(lesson.inputTitle, text: $text, axis: .vertical)
                            .textFieldStyle(.roundedBorder).lineLimit(1...6)
                            .accessibilityIdentifier("lesson-input")
                    }
                }
                if lesson.mode.photoCount > 0 {
                    let count = lesson.mode.photoCount
                    let prompt = count == 1 ? "Choose a photo" : "Choose \(count) photos in order"
                    let photoTitle = photos.isEmpty ? prompt : "\(photos.count) of \(count) selected"
                    PhotosPicker(selection: $photos, maxSelectionCount: count, selectionBehavior: .ordered, matching: .images) {
                        Label(photoTitle, systemImage: "photo.on.rectangle")
                    }
                    Text("These photos stay on this device.").font(.footnote)
                    if lesson.mode == .cloudReview {
                        Text("Review the proposed text before sending it to Private Cloud Compute.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
                if lesson.mode == .index {
                    Text("This example can add the displayed sample to this device’s Spotlight index.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                if lesson.mode == .lookup {
                    Text("The on-device model can search this app’s indexed items. Add a sample in chapter 05 first.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                if lesson.mode == .cloud {
                    Text("This example can send its sample text to Apple. Use fictional details.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                if lesson.mode == .preview {
                    Text("Preview the request here. Run the intent in Shortcuts for a system dialog.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                HStack {
                    Button(running ? "Cancel" : lesson.mode.rawValue) {
                        if running {
                            running = false
                        } else if lesson.mode == .confirm {
                            confirming = true
                        } else {
                            removing = false
                            running = true
                        }
                    }
                        .buttonStyle(.borderedProminent)
                        .accessibilityIdentifier("run-example")
                        .disabled(photos.count != lesson.mode.photoCount)
                    if lesson.mode == .index && !running {
                        Button("Remove from Spotlight") {
                            removing = true
                            running = true
                        }
                    }
                    if running { ProgressView().controlSize(.small) }
                }
                if let errorText {
                    Label(errorText, systemImage: "exclamationmark.circle")
                        .foregroundStyle(.red).textSelection(.enabled)
                }
                if !output.isEmpty {
                    GroupBox("Result") {
                        Text(output).textSelection(.enabled)
                            .font(lesson.mode == .recipe ? .callout.monospaced() : .body)
                            .frame(maxWidth: .infinity, alignment: .leading).padding(.vertical, 4)
                            .accessibilityIdentifier("lesson-result")
                    }
                    if [.share, .cloud, .device].contains(lesson.mode),
                       let transfer = try? JSONDecoder().decode(DeskHandoff.self, from: Data(output.utf8)),
                       (try? transfer.validate(for: transfer.recipient)) != nil {
                        ShareLink(item: transfer, preview: SharePreview(transfer.reference)) {
                            Label("Share with \(transfer.recipient.rawValue)", systemImage: "square.and.arrow.up")
                        }
                    }
                }
                Link("Walk through the source", destination: lesson.readerURL)
            }
            .frame(maxWidth: 700, alignment: .leading).padding(24).frame(maxWidth: .infinity)
        }
        .navigationTitle(lesson.id)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        .scrollDismissesKeyboard(.interactively)
        #endif
        .alert(lesson.title, isPresented: $confirming) {
            Button("Cancel", role: .cancel) {}
            Button("Allow once") { running = true }
        } message: { Text(lesson.story) }
        .alert("Review step", isPresented: $presentingRequest) {
            Button("Cancel", role: .cancel) { decide(false) }
            Button("Allow once") { decide(true) }
        } message: { Text(request) }
        .onDisappear { decide(false) }
        .onAppear { text = lesson.initial }
        .task(id: running) {
            guard running else { return }
            errorText = nil
            output = ""
            do {
                var data: [Data] = []
                for photo in photos {
                    guard let image = try await photo.loadTransferable(type: Data.self) else {
                        throw DeskError("The selected image could not be read.")
                    }
                    data.append(image)
                }
                let input = LessonInput(text, images: data, removeFromIndex: removing, confirm: review) { partial in
                    if !Task.isCancelled { output = partial }
                }
                let answer = try await lesson.run(input)
                try Task.checkCancellation()
                output = answer
            } catch {
                if !Task.isCancelled { errorText = error.localizedDescription }
            }
            if !Task.isCancelled { running = false }
        }
    }
}
