import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

public struct TipBelemJar: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Tip the Belém Christmas counter"
    public static let supportedModes: IntentModes = .foreground

    // region: parameter-1
    // focus: IntentCurrencyAmount
    @Parameter(title: "Counter tip") var tip: IntentCurrencyAmount
    // endregion: parameter-1

    func jar() throws -> Offering {
        guard tip.currencyCode == "EUR" else { throw DeskError("The counter takes euros.") }
        // region: decimal-2
        // focus: Offering.tip(euros: tip.amount)
        return try Offering.tip(euros: tip.amount)
        // endregion: decimal-2
    }

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        let offer = try jar()
        let price = try await VenueDesk.shared.product(for: offer).displayPrice
        try await requestConfirmation(actionName: .buy, dialog: "Tip Belém \(price)?")
        let thanks = try await VenueDesk.shared.purchase(offer)
        // region: providesdialog-3
        // focus: .result(dialog:
        return .result(dialog: "\(thanks)")
        // endregion: providesdialog-3
    }
}

enum F01E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = TipBelemJar()
        action.tip = IntentCurrencyAmount(amount: Decimal(try input.positiveAmount(limit: 5)), currencyCode: "EUR")
        return try action.jar().title
    }
}
