import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.blade
        let routes = plan.legs.map { "\($0.address.nickname) receives \($0.chain.rawValue)" }
        // region: instructionsbuilder-1
        // focus: @InstructionsBuilder
        @InstructionsBuilder func briefRules() -> Instructions {
            "Write a two-sentence briefing for an offline simulation. Include the word simulated."
            "Name the funding chain \(plan.funding.chain.rawValue) and all three payees."
            routes.joined(separator: ". ")
        }
        // endregion: instructionsbuilder-1
        let session = LanguageModelSession(model: try ModelCheck.local(), instructions: briefRules())
        let brief = try await session.respond(to: "Summarize \(plan.title) without claiming it has settled.").content
        // region: respond-to-2
        // focus: allSatisfy
        guard ["simulated", "base", "ethereum", "solana"].allSatisfy({ brief.localizedStandardContains($0) }) else {
            return "Use the verified ledger instead.\n\(plan.confirmation)"
        }
        // endregion: respond-to-2
        return brief
    }
}
