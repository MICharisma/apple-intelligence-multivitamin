import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

public struct TipKilnCrew: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Tip the Oaxaca kiln crew"
    public static let supportedModes: IntentModes = .foreground
    public static var parameterSummary: some ParameterSummary { Summary("Review kiln tip") }

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        let desk = VenueDesk.shared
        let price = try await desk.product(for: .kiln).displayPrice
        try await requestConfirmation(actionName: .buy, dialog: "Tip the kiln crew \(price)?")
        let receipt = try await desk.purchase(.kiln)
        return .result(dialog: "\(receipt)")
    }
}

enum F04E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "\(Offering.kiln.venue) · \(Offering.kiln.title)\n\(Offering.kiln.id)"
    }
}
