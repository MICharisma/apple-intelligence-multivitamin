#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class CounterByNameTests: XCTestCase {
    @MainActor func testCounterByName() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Honorarium")
        // region: intentdefinitions-1
        // focus: definitions.intents["TipBelemJar"]
        let tip = definitions.intents["TipBelemJar"]
        // endregion: intentdefinitions-1
        // region: makeintent-2
        // focus: IntentCurrencyAmount(amount: 4
        let instance = tip.makeIntent(tip: IntentCurrencyAmount(amount: 4, currencyCode: "EUR"))
        // endregion: makeintent-2
        XCTAssertEqual(instance.identifier, "TipBelemJar")
        do {
            // region: run-3
            // focus: instance.run()
            _ = try await instance.run()
            XCTFail("The counter accepted a four-euro tip.")
            // endregion: run-3
        } catch {
            XCTAssertTrue(error.localizedDescription.contains("€3"), error.localizedDescription)
        }
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

enum F09E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumIntentTests → CounterByNameTests.\nThe unsupported €4 amount should return the menu of allowed prices. No purchase is requested."
    }
}
#endif
