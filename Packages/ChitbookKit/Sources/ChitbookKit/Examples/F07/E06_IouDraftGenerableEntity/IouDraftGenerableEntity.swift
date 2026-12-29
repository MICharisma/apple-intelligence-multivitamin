import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
// region: appentity-generable-1
// focus: .generable
@AppEntity(.generable)
// endregion: appentity-generable-1
struct IOUDraft: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Proposed print-room IOU")
    @Property(title: "Hours", description: "A positive whole number of overtime hours.") var hours: Int
    @Property(title: "Reason", description: "A short description of the print job.") var reason: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(hours) hours · \(reason)") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReadBackIOU: AppIntent {
    static let title: LocalizedStringResource = "Read back a proposed print-room IOU"
    static let description = IntentDescription("Review a draft before Nino records any hours.")
    // region: parameter-2
    // focus: var draft: IOUDraft
    @Parameter(title: "Proposed debt") var draft: IOUDraft
    // endregion: parameter-2

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: transientappentity-3
        // focus: (1...24).contains(draft.hours)
        guard (1...24).contains(draft.hours), !draft.reason.isEmpty else { throw DeskError("Check the hours and job.") }
        // endregion: transientappentity-3
        return .result(value: "Oliwia · \(draft.hours) hours · \(draft.reason)")
    }
}

enum F07E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let draft = IOUDraft()
        draft.hours = try input.positiveAmount(limit: 24)
        draft.reason = "Quince proofs"
        let reading = ReadBackIOU()
        reading.draft = draft
        return try await reading.perform().value ?? ""
    }
}
