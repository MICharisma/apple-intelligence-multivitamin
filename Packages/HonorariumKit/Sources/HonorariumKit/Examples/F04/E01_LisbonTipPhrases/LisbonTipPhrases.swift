import AppIntents
import Foundation
import MultivitaminSupport

enum F04E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appshortcut-1
        // focus: TipBelemJar()
        let action = TipBelemJar()
        // endregion: appshortcut-1
        action.tip = IntentCurrencyAmount(amount: 3, currencyCode: "EUR")
        // region: intentcurrencyamount-2
        // focus: action.jar()
        return "Dar gorjeta em Belém com Honorarium\n\(try action.jar().title)"
        // endregion: intentcurrencyamount-2
    }
}
