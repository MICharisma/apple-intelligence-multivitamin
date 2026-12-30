import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

public struct UnlockFingering: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Unlock advanced koto fingering"
    public static let supportedModes: IntentModes = .foreground

    static func explain(_ error: Product.PurchaseError) -> DeskError {
        switch error {
        case .purchaseNotAllowed: DeskError("Purchases are disabled for this lesson account.")
        case .productUnavailable: DeskError("The advanced fingering pack is off the shelf.")
        default: DeskError(error.localizedDescription)
        }
    }

    @MainActor public func perform() async throws -> some IntentResult & ReturnsValue<String> {
        do {
            let price = try await VenueDesk.shared.product(for: .koto).displayPrice
            try await requestConfirmation(actionName: .buy, dialog: "Unlock advanced fingering for \(price)?")
            return .result(value: try await VenueDesk.shared.purchase(.koto))
        } catch let error as Product.PurchaseError {
            throw Self.explain(error)
        }
    }
}

enum F01E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        [Product.PurchaseError.purchaseNotAllowed, .productUnavailable]
            .map { UnlockFingering.explain($0).localizedDescription }.joined(separator: "\n")
    }
}
