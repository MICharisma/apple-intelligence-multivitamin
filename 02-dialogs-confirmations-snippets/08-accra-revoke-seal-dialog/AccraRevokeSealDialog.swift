import AppIntents
import Foundation
import MultivitaminSupport

struct WithdrawSiltSeal: AppIntent {
    static let title: LocalizedStringResource = "Withdraw the Accra silt certificate"
    static let isDiscoverable = true
    @Parameter(title: "Reason") var reason: String

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        guard let current = SealDesk.shared.active(for: .silt) else { throw DeskError("No active silt report.") }
        let action = ConfirmationActionName.custom(
            acceptLabel: "Revoke", acceptAlternatives: ["Withdraw"],
            denyLabel: "Keep seal", denyAlternatives: ["Cancel"], destructive: true
        )
        try await requestConfirmation(actionName: action, dialog: "\(PreviewWithdrawal.question(current.id, reason: reason))")
        try SealDesk.shared.revoke(current.id, because: reason)
        return .result(dialog: "Seal \(current.id) withdrawn.")
    }
}

enum F02E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let active = SealDesk.shared.active(for: .silt)?.id ?? "No active seal. Run Certify the Accra silt report first."
        return "\(active)\nProposed reason · \(input.text)"
    }
}
