import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct HoldSnapshot {
    var chain: String
    var reference: String
    var state: String
}

struct LoomHold: Tool {
    let description = "Look up the simulated Chiang Mai hold."
    @Generable struct Arguments { @Guide(.anyOf(["solana"])) var chain: String }

    func call(arguments: Arguments) async throws -> HoldSnapshot {
        let plan = Bounty.loom
        // region: tool-call-1
        // focus: ChainID(rawValue:
        guard let chain = ChainID(rawValue: arguments.chain), plan.funding.chain == chain else {
            throw DeskError("Try the loom’s funding rail.")
        }
        // endregion: tool-call-1
        return await MainActor.run {
            let purse = Purse.shared
            // region: generable-2
            // focus: HoldSnapshot
            let state = if purse.isSettled(plan) { "settled" }
                else if purse.released.contains(plan.id) { "pending" }
                else if purse.posted[plan.id] != nil { "held" }
                else { "unposted" }
            return HoldSnapshot(chain: chain.rawValue, reference: plan.id, state: state)
            // endregion: generable-2
        }
    }
}

enum F12E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let tool = LoomHold()
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [tool])
        do {
            let result = try await session.respond(to: "Call LoomHold to read the simulated Solana status. Report its state.",
                                                   contextOptions: .init())
            return "\(ModelCheck.trace(session))\n\(result.content)"
        } catch LanguageModelError.guardrailViolation, LanguageModelError.refusal {
            // region: languagemodelerror-3
            // focus: tool.call
            let row = try await tool.call(arguments: .init(chain: ChainID.solana.rawValue))
            // endregion: languagemodelerror-3
            return "Simulator only · \(row.reference) · \(row.chain) · \(row.state)"
        }
    }
}
