import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct UnlockGredaMolds: AppIntent {
    static let title: LocalizedStringResource = "Unlock the Oaxaca greda molds"
    static let supportedModes: IntentModes = .foreground

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        // region: product-displayprice-1
        // focus: .displayPrice
        let price = try await VenueDesk.shared.product(for: .mold).displayPrice
        // endregion: product-displayprice-1
        // region: requestconfirmation-2
        // focus: actionName: .buy
        try await requestConfirmation(actionName: .buy, dialog: "Unlock the mold set for \(price)?")
        // endregion: requestconfirmation-2
        // region: providesdialog-3
        // focus: purchase(.mold)
        let result = try await VenueDesk.shared.purchase(.mold)
        return .result(dialog: "\(result)")
        // endregion: providesdialog-3
    }
}

enum F02E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let item = Offering.mold
        return "\(item.title) · \(item.id)\nOne permanent unlock. Review the local price in Shortcuts."
    }
}
