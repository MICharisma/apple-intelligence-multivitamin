import AppIntents
import Foundation
import MultivitaminSupport

struct ReleaseFerryTip: AppIntent {
    static let title: LocalizedStringResource = "Release the simulated ferry tip"

    // region: mainactor-1
    // focus: @MainActor
    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
    // endregion: mainactor-1
        let plan = Bounty.ferry
        // region: requestconfirmation-2
        // focus: plan.confirmation
        try await requestConfirmation(actionName: .send, dialog: "\(plan.confirmation)\nUse Bitcoin if it expires?")
        // endregion: requestconfirmation-2
        let purse = Purse.shared
        try purse.post(plan)
        // region: providesdialog-3
        // focus: purse.release(plan, by: plan.releaser)
        return .result(dialog: "\(try purse.release(plan, by: plan.releaser))")
        // endregion: providesdialog-3
    }
}

enum F01E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let clock = Purse()
        try clock.post(.ferry)
        try clock.release(.ferry, by: Bounty.ferry.releaser)
        for _ in 0..<(try input.positiveAmount(limit: 50)) { try clock.advance() }
        return clock.entries.map { "\($0.leg.address.id) · \($0.state.rawValue)" }.joined(separator: "\n")
    }
}
