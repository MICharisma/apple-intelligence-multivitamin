import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.cloud()
        let prompt = "Critique the pacing of this panel in two sentences. \(Work.panel.observation)"
        let levels: [ContextOptions.ReasoningLevel] = [.light, .moderate, .deep]
        var reviews: [String] = []
        for level in levels {
            try Task.checkCancellation()
            guard !model.quotaUsage.isLimitReached else { reviews.append("Daily limit reached."); break }
            let session = LanguageModelSession(model: model)
            let result = try await session.respond(to: prompt, contextOptions: .init(reasoningLevel: level))
            reviews.append("\(level) · \(result.content)")
            input.progress(reviews.joined(separator: "\n\n"))
        }
        return reviews.joined(separator: "\n\n")
    }
}
