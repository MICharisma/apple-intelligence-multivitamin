import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let prefix = "Ask one question about the framing of panel seven. "
        // region: prewarm-1
        // focus: session.prewarm(promptPrefix:
        session.prewarm(promptPrefix: Prompt(prefix))
        // endregion: prewarm-1
        let panel = Work.panel
        try Task.checkCancellation()
        // region: prompt-2
        // focus: prefix + panel.observation
        let question = Prompt(prefix + panel.observation)
        // endregion: prompt-2
        return try await session.respond(to: question).content
    }
}
