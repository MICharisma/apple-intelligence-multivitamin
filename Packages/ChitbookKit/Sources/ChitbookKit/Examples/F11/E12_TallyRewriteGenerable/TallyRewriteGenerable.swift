import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct TallyRewrite {
    // region: guide-1
    // focus: var originalID: String
    @Guide(description: "Copy the original identifier character for character. Do not translate it.")
    var originalID: String
    // endregion: guide-1
    @Guide(description: "A single ledger line that keeps the original count and name.") var line: String
}

enum F11E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = TallyEntity(id: "LP-09", spoken: "Two blue fringes owed to Luz")
        let session = LanguageModelSession(model: try ModelCheck.local())
        let rewritten = try await session.respond(to: "ID \(source.id), text \(source.spoken)", generating: TallyRewrite.self).content
        // region: generable-2
        // focus: rewritten.originalID == source.id
        guard rewritten.originalID == source.id else {
            return "Changed ID. Retain \(source.id) · \(source.spoken)."
        }
        // endregion: generable-2
        return "\(source.id) · \(rewritten.line)"
    }
}
