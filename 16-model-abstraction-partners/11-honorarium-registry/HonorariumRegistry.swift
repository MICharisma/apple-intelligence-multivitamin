import Foundation
import FoundationModels
import MultivitaminSupport

actor RoomRegistry {
    private var preview = false

    func useRehearsal(_ value: Bool) { preview = value }

    func writer() throws -> any LanguageModel {
        if preview { return ReplayModel("Tonight the late set belongs to the whole room.") }
        return try ModelCheck.local()
    }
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
        } catch LanguageModelError.guardrailViolation, LanguageModelError.refusal {
            return "The model declined the welcome. Enter rehearsal to hear the prepared line."
        }
    }
}
