#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class CritiqueLaunchTests: XCTestCase {
    @MainActor func testCritiqueLaunch() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.PaintedBench")
        // region: intentdefinitions-1
        // focus: "StartBenchCritique"
        let assay = definitions.intents["StartBenchCritique"]
        // endregion: intentdefinitions-1
        let result = try await assay.makeIntent().run()
        // region: resolvedintentresult-2
        // focus: try result.value
        let reference: String = try result.value
        XCTAssertEqual(reference, "assay-ALB-441")
        // endregion: resolvedintentresult-2
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

enum F09E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run PaintedBenchIntentTests → CritiqueLaunchTests.\nOpening the assay should return assay-ALB-441."
    }
}
#endif
