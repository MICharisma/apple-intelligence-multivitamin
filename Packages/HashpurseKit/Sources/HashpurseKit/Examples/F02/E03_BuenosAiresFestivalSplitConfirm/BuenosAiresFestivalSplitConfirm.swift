import AppIntents
import Foundation
import MultivitaminSupport

struct ConfirmFestivalSplit: AppIntent {
    static let title: LocalizedStringResource = "Confirm the Palermo festival split"

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let desk = Purse.shared
        let plan = Bounty.festival
        // region: requestconfirmation-1
        // focus: plan.confirmation
        try await requestConfirmation(actionName: .pay, dialog: "\(plan.confirmation)\nRelease five simulated legs?")
        // endregion: requestconfirmation-1
        try desk.post(plan)
        let receipt = try desk.release(plan, by: plan.releaser)
        // region: returnsvalue-2
        // focus: desk.remainder
        return .result(value: "\(receipt) Held back \(desk.remainder) wei.")
        // endregion: returnsvalue-2
    }
}

enum F02E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.festival
        return "\(plan.confirmation)\nUnassigned · \(plan.funding.units % Int64(plan.legs.count)) wei"
    }
}
