import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let request = Prompt(
            "Write one short thank-you to Lars starting with Thank you, Lars. Mention \(input.text). Sound like a boatwright, without prices or sales talk."
        )
        return try await session.respond(to: request).content
    }
}
