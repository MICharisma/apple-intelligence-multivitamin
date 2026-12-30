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
        let stage = if desk.isSettled(plan) { "settled" }
                    else if desk.released.contains(plan.id) { "released" }
                    else if desk.posted[plan.id] != nil { "posted" }
                    else { "quote" }
        return .result(value: "\(stage)\n\(plan.confirmation)")
    }
}

enum F08E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: turbine-bounty-lifecycle",
            "description: Post, review or release the simulated Hellisheiði blade repair bounty.",
            "---"
        ].joined(separator: "\n")
        let guidance = [
            "Ask whether the operator wants a quote, a hold or a release. Use InspectBladeBounty for the current state. Post on Base only on request. The inspector receives Ethereum and the two welders receive separate Solana legs.",
            "For a release, ask Sigríður to check the blade seal from Deedmark and the three destinations. If any proof is missing, pause. Use ReleaseBladeHold with all three payees. Wait for the system confirmation.",
            "Use InspectBladeBounty to check again. Posted, released and settled mean different things. No chain moves until the simulator advances. Never ask for a key or a real address.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
