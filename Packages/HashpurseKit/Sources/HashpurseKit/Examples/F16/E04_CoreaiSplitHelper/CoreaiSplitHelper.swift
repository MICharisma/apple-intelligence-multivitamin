import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PanelPlan {
    @Guide(.anyOf(["solana", "lightning", "base"])) var primaryRail: String
    @Guide(.range(0...100)) var cleanupPercent: Int
}

enum F16E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model: any LanguageModel
        let label: String
        if let load = WorkshopModels.coreAI {
            // region: languagemodel-1
            // focus: try await load()
            model = try await load()
            // endregion: languagemodel-1
            label = "Core AI"
        } else {
            model = try ModelCheck.local()
            label = "System model · Core AI weights absent"
        }
        // region: languagemodelcapabilities-2
        // focus: .guidedGeneration
        guard model.capabilities.contains(.guidedGeneration) else {
            return "\(label) needs a model with guided generation."
        }
        // endregion: languagemodelcapabilities-2
        let session = LanguageModelSession(model: model)
        let proposal = try await session.respond(to: "Propose a share of panel cleanup work on the simulated Solana rail.",
                                                 generating: PanelPlan.self).content
        guard ChainID(rawValue: proposal.primaryRail) == Bounty.mapo.legs[0].chain else { return "\(label) · rail mismatch." }
        return "\(label) · work only · \(proposal.cleanupPercent)% cleanup · \(100 - proposal.cleanupPercent)% other tasks"
    }
}
