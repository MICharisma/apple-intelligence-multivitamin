import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct InspectBladeBounty: AppIntent {
    static let title: LocalizedStringResource = "Check or post the simulated turbine hold"
    static let description = IntentDescription("Read the Base hold and the three legs. Set post only to create a requested hold.")
    @Parameter(title: "Post a new hold", default: false) var post: Bool

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let desk = Purse.shared
        let plan = Bounty.blade
        if post, desk.posted[plan.id] == nil { try desk.post(plan) }
        // region: blade-state
        // focus: desk.isSettled(plan)
        let stage = if desk.isSettled(plan) { "settled" }
                    else if desk.released.contains(plan.id) { "released" }
                    else if desk.posted[plan.id] != nil { "posted" }
                    else { "quote" }
        // endregion: blade-state
        return .result(value: "\(stage)\n\(plan.confirmation)")
    }
}

enum F08E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: turbine-bounty-lifecycle",
            // region: skill-md-1
            // focus: Post, review or release
            "description: Post, review or release the simulated Hellisheiði blade repair bounty.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: Post on Base only on request
            "Ask whether the operator wants a quote, a hold or a release. Use InspectBladeBounty for the current state. Post on Base only on request. The inspector receives Ethereum and the two welders receive separate Solana legs.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: ReleaseBladeHold
            "For a release, ask Sigríður to check the blade seal from Deedmark and the three destinations. If any proof is missing, pause. Use ReleaseBladeHold with all three payees. Wait for the system confirmation.",
            // endregion: skill-guidance-3
            // region: skill-guidance-4
            // focus: Posted, released and settled
            "Use InspectBladeBounty to check again. Posted, released and settled mean different things. No chain moves until the simulator advances. Never ask for a key or a real address.",
            // endregion: skill-guidance-4
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
