import Foundation
import FoundationModels
import MultivitaminSupport

private func citeDeed<M: LanguageModel>(_ evidence: Evidence, with model: M) async throws -> String {
    let session = LanguageModelSession(model: model, instructions: "Describe only the documented repair. One sentence.")
    return try await session.respond(to: evidence.record).content
}

enum F16E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let writer: any LanguageModel
        if input.text == "replay" {
            writer = ReplayModel("The crew tested the repaired wrist during curtain call.")
        } else {
            writer = try ModelCheck.local()
        }
        return try await citeDeed(.thread, with: writer)
    }
}
