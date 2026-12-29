import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.cloud()
        let prompt = "Critique the pacing of this panel in two sentences. \(Work.panel.observation)"
        // region: reasoninglevel-1
        // focus: ContextOptions.ReasoningLevel
        let levels: [ContextOptions.ReasoningLevel] = [.light, .moderate, .deep]
        // endregion: reasoninglevel-1
        var reviews: [String] = []
        for level in levels {
            try Task.checkCancellation()
            guard !model.quotaUsage.isLimitReached else { reviews.append("Daily limit reached."); break }
            // region: languagemodelsession-2
            // focus: LanguageModelSession(model: model)
            let session = LanguageModelSession(model: model)
            let result = try await session.respond(to: prompt, contextOptions: .init(reasoningLevel: level))
            reviews.append("\(level) · \(result.content)")
            // endregion: languagemodelsession-2
            input.progress(reviews.joined(separator: "\n\n"))
        }
        return reviews.joined(separator: "\n\n")
    }
}
