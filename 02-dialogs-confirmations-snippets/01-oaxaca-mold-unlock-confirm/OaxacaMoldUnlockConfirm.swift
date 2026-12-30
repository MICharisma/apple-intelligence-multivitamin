import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct UnlockGredaMolds: AppIntent {
    static let title: LocalizedStringResource = "Unlock the Oaxaca greda molds"
    static let supportedModes: IntentModes = .foreground

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let price = try await VenueDesk.shared.product(for: .mold).displayPrice
        try await requestConfirmation(actionName: .buy, dialog: "Unlock the mold set for \(price)?")
        let result = try await VenueDesk.shared.purchase(.mold)
        return .result(dialog: "\(result)")
    }
}

enum F02E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let item = Offering.mold
        return "\(item.title) · \(item.id)\nOne permanent unlock. Review the local price in Shortcuts."
    }
}
