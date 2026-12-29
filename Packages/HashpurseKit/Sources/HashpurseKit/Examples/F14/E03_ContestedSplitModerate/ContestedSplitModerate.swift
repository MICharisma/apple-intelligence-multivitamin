import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.festival
        // region: contextoptions-1
        // focus: .moderate
        let review = ContextOptions(reasoningLevel: .moderate)
        // endregion: contextoptions-1
        let amount = plan.funding.units
        let count = Int64(plan.legs.count)
        let alternatives = "One printer asks for Solana instead. There is no exchange-rate fixture."
        let session = LanguageModelSession(model: try ModelCheck.cloud())
        let note = try await session.respond(to: """
            Review the disagreement in this fictional print collective. Explain what needs a new quote.
            Do not assign amounts or release funds. \(plan.confirmation)
            \(alternatives)
            """, contextOptions: review)
        // region: contextoptions-2
        // focus: amount % count
        let remainder = amount % count
        // endregion: contextoptions-2
        return "Desk remainder · \(remainder) \(plan.funding.chain.unit)\nReview only · \(note.content)"
    }
}
