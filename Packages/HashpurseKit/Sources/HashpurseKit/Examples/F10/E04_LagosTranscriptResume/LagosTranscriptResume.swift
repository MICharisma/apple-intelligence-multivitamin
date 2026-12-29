import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let day = LanguageModelSession(model: model, instructions: "Describe a simulated radio split. Never claim settlement.")
        _ = try await day.respond(to: "Remember: the listener sends Lightning and the two hosts receive Base. Acknowledge in five words.")
        // region: transcript-1
        // focus: day.transcript
        let handover = day.transcript
        // endregion: transcript-1
        // region: languagemodelsession-2
        // focus: transcript: handover
        let night = LanguageModelSession(model: model, transcript: handover)
        // endregion: languagemodelsession-2
        return try await night.respond(to: "Write one short line naming both rails for the next host.").content
    }
}
