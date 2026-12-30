import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let prefix = "Ask one question about the framing of panel seven. "
        session.prewarm(promptPrefix: Prompt(prefix))
        let panel = Work.panel
        try Task.checkCancellation()
        let question = Prompt(prefix + panel.observation)
        return try await session.respond(to: question).content
    }
}
