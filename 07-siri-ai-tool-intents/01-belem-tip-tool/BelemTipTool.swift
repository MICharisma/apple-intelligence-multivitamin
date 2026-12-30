import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct TipChristmasCrew: AppIntent {
    static let title: LocalizedStringResource = "Thank the Belém pastry crew"
    static let supportedModes: IntentModes = .foreground
    static let description = IntentDescription(
        "Give the holiday shift a one-time tip of 1, 3 or 5 euros. This never unlocks a pack.",
        categoryName: "Belém", searchKeywords: ["pastry", "tip", "Christmas"])
    @Parameter(title: "Whole euros", default: 3) var euros: Int

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let item = try Offering.tip(euros: Decimal(euros))
        let price = try await VenueDesk.shared.product(for: item).displayPrice
        try await requestConfirmation(actionName: .buy, dialog: "Thank the holiday shift with \(price)?")
        let message = try await VenueDesk.shared.purchase(item)
        return .result(dialog: "\(message)")
    }
}

enum F07E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let request = TipChristmasCrew()
        request.euros = try input.positiveAmount(limit: 5)
        return try Offering.tip(euros: Decimal(request.euros)).title
    }
}
