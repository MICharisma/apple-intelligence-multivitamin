import AppIntents
import Foundation
import MultivitaminSupport

struct ReleaseFerryTip: AppIntent {
    static let title: LocalizedStringResource = "Release the simulated ferry tip"

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let plan = Bounty.ferry
        try await requestConfirmation(actionName: .send, dialog: "\(plan.confirmation)\nUse Bitcoin if it expires?")
        let purse = Purse.shared
        try purse.post(plan)
        return .result(dialog: "\(try purse.release(plan, by: plan.releaser))")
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
