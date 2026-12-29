import AppIntents
import Foundation
import MultivitaminSupport

struct WithdrawSiltSeal: AppIntent {
    static let title: LocalizedStringResource = "Withdraw the Accra silt certificate"
    // region: isdiscoverable-1
    // focus: isDiscoverable = true
    static let isDiscoverable = true
    // endregion: isdiscoverable-1
    @Parameter(title: "Reason") var reason: String

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        guard let current = SealDesk.shared.active(for: .silt) else { throw DeskError("No active silt report.") }
        // region: confirmationactionname-2
        // focus: destructive: true
        let action = ConfirmationActionName.custom(
            acceptLabel: "Revoke", acceptAlternatives: ["Withdraw"],
            denyLabel: "Keep seal", denyAlternatives: ["Cancel"], destructive: true
        )
        // endregion: confirmationactionname-2
        // region: requestconfirmation-3
        // focus: current.id
        try await requestConfirmation(actionName: action, dialog: "\(PreviewWithdrawal.question(current.id, reason: reason))")
        try SealDesk.shared.revoke(current.id, because: reason)
        // endregion: requestconfirmation-3
        return .result(dialog: "Seal \(current.id) withdrawn.")
    }
}

enum F02E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let active = SealDesk.shared.active(for: .silt)?.id ?? "No active seal. Run Certify the Accra silt report first."
        return "\(active)\nProposed reason · \(input.text)"
    }
}
