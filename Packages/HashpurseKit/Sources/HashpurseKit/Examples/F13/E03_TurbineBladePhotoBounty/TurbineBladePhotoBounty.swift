import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct BladeBrief {
    @Guide(description: "Describe only visible lines or marks. Omit claims about safety.") var observation: String
    // region: guide-1
    // focus: .anyOf(["base"])
    @Guide(.anyOf(["base"])) var fundingChain: String
    // endregion: guide-1
}

enum F13E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.blade
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let blade = try input.photo()
        let draft = try await session.respond(generating: BladeBrief.self) {
            "Draft a visual note for the blade 19 reference photo. Simulated funding rail is Base."
            Attachment(blade)
        }.content
        // region: generable-2
        // focus: ChainID(rawValue:
        guard let chain = ChainID(rawValue: draft.fundingChain), plan.funding.chain == chain else {
            return "Check the desk’s funding rail manually."
        }
        // endregion: generable-2
        return "Draft · \(plan.title) · \(chain.rawValue)\n\(draft.observation)\nInspection still required."
    }
}
