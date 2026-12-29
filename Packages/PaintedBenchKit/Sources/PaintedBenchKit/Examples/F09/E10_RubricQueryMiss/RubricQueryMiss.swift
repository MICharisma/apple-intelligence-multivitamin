#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class RubricMissTests: XCTestCase {
    @MainActor func testRubricMiss() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.PaintedBench")
        let query = definitions.entities["RubricEntity"]
        // region: entitystringquery-1
        // focus: matching: "linea"
        let found = try await query.entities(matching: "linea")
        XCTAssertEqual(found.map(\.identifier.instanceIdentifier), ["line", "type"])
        // endregion: entitystringquery-1
        // region: entities-matching-2
        // focus: matching: "basalto"
        let missing = try await query.entities(matching: "basalto")
        XCTAssertTrue(missing.isEmpty)
        // endregion: entities-matching-2
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

enum F09E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run PaintedBenchIntentTests → RubricMissTests.\nThe unaccented query returns line then type, while basalto returns no rows."
    }
}
#endif
