import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct ConfirmFiddleHour: AppIntent {
    static let title: LocalizedStringResource = "Tip the Tallinn fiddle atelier"
    static let supportedModes: IntentModes = .foreground
    static let accept: LocalizedStringResource = "Toeta töötuba"

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let price = try await VenueDesk.shared.product(for: .fiddle).displayPrice
        let action = ConfirmationActionName.custom(
            acceptLabel: Self.accept, acceptAlternatives: ["Tip the workshop"],
            denyLabel: "Loobu", denyAlternatives: ["Cancel"])
        try await requestConfirmation(actionName: action, dialog: "Tip the extra hour for \(price)?")
        let result = try await VenueDesk.shared.purchase(.fiddle)
        return .result(dialog: "\(result)")
    }
}

enum F02E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "\(String(localized: ConfirmFiddleHour.accept)) · Tip the workshop\n\(Offering.fiddle.title)"
    }
}
