import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct SettlementProposal {
    @Guide(.anyOf(["rack-a", "rack-b"])) var credit: String
    @Guide(.anyOf(["rack-a", "rack-b"])) var debt: String
    @Guide(.range(0...500)) var sheets: Int
}

enum F11E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let proposal = try await session.respond(to: "Propose a match. Credit rack-a +24 sheets. Debt rack-b -24 sheets.",
                                                 generating: SettlementProposal.self).content
        guard proposal.credit == "rack-a", proposal.debt == "rack-b", proposal.sheets == 24 else {
            return "Keep both slips open. The proposed match changed a fact."
        }
        return "Proposed · \(proposal.credit) against \(proposal.debt) · \(proposal.sheets) sheets"
    }
}
