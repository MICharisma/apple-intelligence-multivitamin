import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppEntity(.generable)
struct PayoutMemo: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulation memo")
    // region: appentity-generable-1
    // focus: var destination: ChainID
    @Property(title: "Destination chain") var destination: ChainID
    // endregion: appentity-generable-1
    @Property(title: "Purpose", description: "Reason for this simulated payment, without amounts.") var purpose: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(purpose)") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct QuoteMemo: AppIntent {
    static let title: LocalizedStringResource = "Attach the simulated fee to a payout memo"
    static let description = IntentDescription("Use the rail’s fee schedule and confirmation policy. No payout.")
    @Parameter(title: "Proposed wording") var memo: PayoutMemo

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: appenum-2
        // focus: memo.destination.quote.summary
        .result(value: "\(memo.purpose) · \(memo.destination.quote.summary)")
        // endregion: appenum-2
    }
}

enum F07E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let memo = PayoutMemo()
        memo.destination = .solana
        memo.purpose = input.text
        let action = QuoteMemo()
        action.memo = memo
        return try await action.perform().value ?? ""
    }
}
