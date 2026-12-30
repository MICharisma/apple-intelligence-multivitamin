import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let day = LanguageModelSession(model: model, instructions: "Describe a simulated radio split. Never claim settlement.")
        _ = try await day.respond(to: "Remember: the listener sends Lightning and the two hosts receive Base. Acknowledge in five words.")
        let handover = day.transcript
        let night = LanguageModelSession(model: model, transcript: handover)
        return try await night.respond(to: "Write one short line naming both rails for the next host.").content
    }
}
