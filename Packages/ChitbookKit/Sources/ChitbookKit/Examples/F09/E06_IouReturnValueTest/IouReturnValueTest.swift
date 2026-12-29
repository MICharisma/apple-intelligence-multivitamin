#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class QuinceBalanceTests: XCTestCase {
    @MainActor func testQuinceBalance() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Chitbook")
        // region: makereference-1
        // focus: makeReference(identifier: "tbilisi")
        let printer = definitions.entities["CounterpartyEntity"].makeReference(identifier: "tbilisi")
        // endregion: makereference-1
        // region: makeintent-2
        // focus: makeIntent(to: printer, note:
        let record = definitions.intents["RecordQuinceIOU"]
        let first = try await record.makeIntent(to: printer, note: "First proof").run()
        // endregion: makeintent-2
        // region: resolvedintentresult-3
        // focus: try first.value
        let a: Int = try first.value
        let next = try await record.makeIntent(to: printer, note: "Second proof").run()
        let b: Int = try next.value
        XCTAssertEqual([a, b], [-1, -2])
        // endregion: resolvedintentresult-3
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

enum F09E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookIntentTests → QuinceBalanceTests.\nThe first IOU returns −1 and the second returns −2."
    }
}
#endif
