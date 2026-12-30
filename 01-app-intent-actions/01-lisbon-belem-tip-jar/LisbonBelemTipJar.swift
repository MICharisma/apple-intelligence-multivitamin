import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

public struct TipBelemJar: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Tip the Belém Christmas counter"
    public static let supportedModes: IntentModes = .foreground

    @Parameter(title: "Counter tip") var tip: IntentCurrencyAmount

    func jar() throws -> Offering {
        guard tip.currencyCode == "EUR" else { throw DeskError("The counter takes euros.") }
        return try Offering.tip(euros: tip.amount)
    }

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        let offer = try jar()
        let price = try await VenueDesk.shared.product(for: offer).displayPrice
        try await requestConfirmation(actionName: .buy, dialog: "Tip Belém \(price)?")
        let thanks = try await VenueDesk.shared.purchase(offer)
        return .result(dialog: "\(thanks)")
    }
}

enum F01E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = TipBelemJar()
        action.tip = IntentCurrencyAmount(amount: Decimal(try input.positiveAmount(limit: 5)), currencyCode: "EUR")
        return try action.jar().title
    }
}
