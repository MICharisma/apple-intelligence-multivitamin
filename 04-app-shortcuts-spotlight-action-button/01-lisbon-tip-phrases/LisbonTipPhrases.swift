import AppIntents
import Foundation
import MultivitaminSupport

enum F04E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = TipBelemJar()
        action.tip = IntentCurrencyAmount(amount: 3, currencyCode: "EUR")
        return "Dar gorjeta em Belém com Honorarium\n\(try action.jar().title)"
    }
}
