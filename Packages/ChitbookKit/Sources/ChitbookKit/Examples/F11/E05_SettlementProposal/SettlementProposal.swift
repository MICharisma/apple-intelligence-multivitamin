import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct SettlementProposal {
    // region: guide-1
    // focus: .anyOf(["rack-a", "rack-b"])
    @Guide(.anyOf(["rack-a", "rack-b"])) var credit: String
    // endregion: guide-1
    @Guide(.anyOf(["rack-a", "rack-b"])) var debt: String
    // region: guide-2
    // focus: .range(0...500)
    @Guide(.range(0...500)) var sheets: Int
    // endregion: guide-2
}

enum F11E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let proposal = try await session.respond(to: "Propose a match. Credit rack-a +24 sheets. Debt rack-b -24 sheets.",
                                                 generating: SettlementProposal.self).content
        // region: generable-3
        // focus: proposal.credit == "rack-a"
        guard proposal.credit == "rack-a", proposal.debt == "rack-b", proposal.sheets == 24 else {
            return "Keep both slips open. The proposed match changed a fact."
        }
        // endregion: generable-3
        return "Proposed · \(proposal.credit) against \(proposal.debt) · \(proposal.sheets) sheets"
    }
}
