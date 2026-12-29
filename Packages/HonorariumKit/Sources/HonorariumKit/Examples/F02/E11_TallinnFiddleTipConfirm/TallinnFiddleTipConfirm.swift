import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct ConfirmFiddleHour: AppIntent {
    static let title: LocalizedStringResource = "Tip the Tallinn fiddle atelier"
    static let supportedModes: IntentModes = .foreground
    // region: localizedstringresource-1
    // focus: "Toeta töötuba"
    static let accept: LocalizedStringResource = "Toeta töötuba"
    // endregion: localizedstringresource-1

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let price = try await VenueDesk.shared.product(for: .fiddle).displayPrice
        // region: confirmationactionname-2
        // focus: acceptAlternatives:
        let action = ConfirmationActionName.custom(
            acceptLabel: Self.accept, acceptAlternatives: ["Tip the workshop"],
            denyLabel: "Loobu", denyAlternatives: ["Cancel"])
        // endregion: confirmationactionname-2
        // region: requestconfirmation-3
        // focus: actionName: action
        try await requestConfirmation(actionName: action, dialog: "Tip the extra hour for \(price)?")
        // endregion: requestconfirmation-3
        let result = try await VenueDesk.shared.purchase(.fiddle)
        return .result(dialog: "\(result)")
    }
}

enum F02E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "\(String(localized: ConfirmFiddleHour.accept)) · Tip the workshop\n\(Offering.fiddle.title)"
    }
}
