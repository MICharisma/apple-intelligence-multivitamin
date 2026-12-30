import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReleaseShuttle: AppIntent {
    static let title: LocalizedStringResource = "Release the simulated shuttle payment"
    static let description = IntentDescription("Review the loom repair’s fixed Solana fee and release the simulated leg.")
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let plan = Bounty.loom
        // region: release-shuttle
        // focus: Purse.shared.release(plan, by: plan.releaser)
        try await requestConfirmation(actionName: .pay, dialog: "\(plan.confirmation)\nRelease the simulated repair?")
        try Purse.shared.post(plan)
        return .result(value: try Purse.shared.release(plan, by: plan.releaser))
        // endregion: release-shuttle
    }
}

enum F08E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: loom-bounty",
            // region: skill-md-1
            // focus: simulated Solana priority fees
            "description: Explain a Chiang Mai loom repair hold and simulated Solana priority fees to a weaver.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: QuoteMemo
            "Use QuoteMemo with Solana and the shuttle repair. Say the payment amount, then the extra priority fee in lamports, then the number of slots. A slot is one step of the workshop clock.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: ReleaseShuttle
            "If the weaver wants the hold released, use ReleaseShuttle. Read the simulator confirmation and let the weaver approve. Held, released and confirmed describe different stages.",
            // endregion: skill-guidance-3
            "Keep the language plain. Do not quote a real-world wait time, convert the fee to another currency or offer a faster network.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
