import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), instructions: "Rewrite chits without changing facts.")
        let first = try await session.respond(to: input.text)
        input.progress(first.content)
        let final = try await session.respond(to: "Now put the debtor’s name first and keep the original quantity.")
        return "First pass\n\(first.content)\n\nRevised\n\(final.content)"
    }
}
