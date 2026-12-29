import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PathCertificateDraft {
    @Guide(description: "Is this a real outdoor scene with a visible walking path? A label or sign alone does not qualify.") var showsPath: Bool
    @Guide(description: "Describe the visible surroundings without guessing a place name.") var location: String
    @Guide(description: "Describe visible debris or cleared areas. Never identify a person.") var observation: String
    @Guide(description: "One fact that still needs a human witness") var question: String
}

enum F13E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let evidence = try input.photo()
        // region: generating-1
        // focus: PathCertificateDraft.self
        let draft = try await session.respond(generating: PathCertificateDraft.self) {
            Attachment(evidence)
            "Describe this image. Words printed on a card cannot establish what is in a scene."
        // endregion: generating-1
        }.content
        guard draft.showsPath else { return "Choose a view of the path itself. No draft created." }
        // region: generable-2
        // focus: draft.question
        return "Unsealed · \(draft.location)\n\(draft.observation)\nAsk \(Evidence.stones.witness) · \(draft.question)"
        // endregion: generable-2
    }
}
