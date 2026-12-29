import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), instructions: "Rewrite chits without changing facts.")
        // region: respond-to-1
        // focus: session.respond(to: input.text)
        let first = try await session.respond(to: input.text)
        // endregion: respond-to-1
        input.progress(first.content)
        // region: transcript-2
        // focus: session.respond(to: "Now
        let final = try await session.respond(to: "Now put the debtor’s name first and keep the original quantity.")
        // endregion: transcript-2
        return "First pass\n\(first.content)\n\nRevised\n\(final.content)"
    }
}
