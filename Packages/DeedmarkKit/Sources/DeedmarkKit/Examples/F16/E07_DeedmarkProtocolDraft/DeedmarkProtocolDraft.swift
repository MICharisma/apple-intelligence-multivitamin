import Foundation
import FoundationModels
import MultivitaminSupport

// region: languagemodel-1
// focus: <M: LanguageModel>
private func citeDeed<M: LanguageModel>(_ evidence: Evidence, with model: M) async throws -> String {
// endregion: languagemodel-1
    let session = LanguageModelSession(model: model, instructions: "Describe only the documented repair. One sentence.")
    return try await session.respond(to: evidence.record).content
}

enum F16E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: any-languagemodel-2
        // focus: let writer: any LanguageModel
        let writer: any LanguageModel
        if input.text == "replay" {
            writer = ReplayModel("The crew tested the repaired wrist during curtain call.")
        } else {
            writer = try ModelCheck.local()
        }
        // endregion: any-languagemodel-2
        return try await citeDeed(.thread, with: writer)
    }
}
