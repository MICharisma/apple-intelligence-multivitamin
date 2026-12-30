import AppIntents
import Foundation
import MultivitaminSupport

public struct ConfirmLoomRelease: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Review Solana loom escrow"
    @Parameter(title: "Simulated chain", default: .solana) var chain: ChainID

    // region: parametersummary-1
    // focus: Summary("Review loom release on \(\.$chain)")
    public static var parameterSummary: some ParameterSummary {
        Summary("Review loom release on \(\.$chain)")
    }
    // endregion: parametersummary-1

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        guard chain == Bounty.loom.funding.chain else { throw DeskError("The loom hold is on Solana.") }
        // region: requestconfirmation-2
        // focus: chain.quote.summary
        try await requestConfirmation(actionName: .send, dialog: "Release the simulated loom hold? \(chain.quote.summary)")
        // endregion: requestconfirmation-2
        try Purse.shared.post(.loom)
        let result = try Purse.shared.release(.loom, by: Bounty.loom.releaser)
        return .result(dialog: "\(result)")
    }
}

enum F02E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        Bounty.loom.confirmation
    }
}
