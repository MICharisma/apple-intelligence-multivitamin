import Foundation
import FoundationModels
import MultivitaminSupport

// region: generable-1
// focus: CivicDraft
@Generable struct CivicDraft {
    var citation: String
    var questionForCrew: String
}
// endregion: generable-1

enum F14E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = Evidence.silt
        guard source.publicSource else { throw DeskError("Choose a public report for this exercise.") }
        let session = LanguageModelSession(model: try ModelCheck.cloud(),
                                           instructions: "Summarize only documented work. Avoid guarantees, dates or invented names.")
        // region: generating-2
        // focus: generating: CivicDraft.self
        let draft = try await session.respond(to: source.record, generating: CivicDraft.self,
                                             contextOptions: .init(reasoningLevel: .moderate)).content
        // endregion: generating-2
        return "Unsealed · \(draft.citation)\nCheck with \(source.witness) · \(draft.questionForCrew)"
    }
}
