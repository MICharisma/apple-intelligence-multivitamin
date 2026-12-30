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
        let assay = definitions.intents["StartBenchCritique"]
        let result = try await assay.makeIntent().run()
        let reference: String = try result.value
        XCTAssertEqual(reference, "assay-ALB-441")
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
