import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct CivicDraft {
    var citation: String
    var questionForCrew: String
}

enum F14E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = Evidence.silt
        guard source.publicSource else { throw DeskError("Choose a public report for this exercise.") }
        let session = LanguageModelSession(model: try ModelCheck.cloud(),
                                           instructions: "Summarize only documented work. Avoid guarantees, dates or invented names.")
        let draft = try await session.respond(to: source.record, generating: CivicDraft.self,
                                             contextOptions: .init(reasoningLevel: .moderate)).content
        return "Unsealed · \(draft.citation)\nCheck with \(source.witness) · \(draft.questionForCrew)"
    }
}
