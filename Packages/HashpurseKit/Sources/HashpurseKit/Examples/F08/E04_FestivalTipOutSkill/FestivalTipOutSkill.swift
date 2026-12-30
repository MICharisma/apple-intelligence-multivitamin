import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct FestivalProgress: AppIntent {
    static let title: LocalizedStringResource = "Inspect the simulated festival payout"
    static let description = IntentDescription("Read the current hold and all festival legs without posting or releasing.")
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let desk = Purse.shared
        // region: festival-rows
        // focus: desk.entries.filter { $0.bounty == Bounty.festival.id }
        let rows = desk.entries.filter { $0.bounty == Bounty.festival.id }
        let status = rows.isEmpty ? "No transfers" : (desk.isSettled(.festival) ? "Settled" : "Pending")
        let report = rows.map { "\($0.leg.line) · \($0.state.rawValue)" }
        // endregion: festival-rows
        return .result(value: ([status] + report).joined(separator: "\n"))
    }
}

enum F08E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: festival-tip-out",
            // region: skill-md-1
            // focus: have all been paid
            "description: Explain whether the Palermo festival printers have all been paid in the local simulator.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: FestivalProgress
            "Use FestivalProgress to inspect the simulated Ethereum hold and each destination. If there are no transfers, explain that a human can start the five-leg release from the purse.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: every Base leg
            "Never mark the festival settled on the strength of the funding chain alone. Wait until every Base leg and any Solana leg in the plan is confirmed. Do not start a second release to fix a pending leg.",
            // endregion: skill-guidance-3
            "Report each pending rail in its own units. The remainder stays at the desk until the operator chooses to export a chit.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
