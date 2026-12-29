import Foundation
import FoundationModels
import MultivitaminSupport

// region: actor-1
// focus: actor RoomRegistry
actor RoomRegistry {
// endregion: actor-1
    private var preview = false

    func useRehearsal(_ value: Bool) { preview = value }

    // region: any-languagemodel-2
    // focus: func writer()
    func writer() throws -> any LanguageModel {
        if preview { return ReplayModel("Tonight the late set belongs to the whole room.") }
        return try ModelCheck.local()
    }
    // endregion: any-languagemodel-2
}

enum F16E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let desk = RoomRegistry()
        await desk.useRehearsal(input.text == "rehearsal")
        let model = try await desk.writer()
        let session = LanguageModelSession(model: model)
        do {
            let note = try await session.respond(to: "Welcome tonight’s listeners to the District Six jazz room in one short sentence.")
            return "\(model is ReplayModel ? "Rehearsal" : "On device") · \(note.content)"
        // region: decline
        // focus: LanguageModelError.refusal
        } catch LanguageModelError.guardrailViolation, LanguageModelError.refusal {
            return "The model declined the welcome. Enter rehearsal to hear the prepared line."
        }
        // endregion: decline
    }
}
