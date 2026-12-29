#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class WitnessReferenceTests: XCTestCase {
    @MainActor func testWitnessReference() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Deedmark")
        guard #available(iOS 27.3, macOS 27.3, *) else { throw XCTSkip("DraftCitation requires Siri AI tools.") }
        // region: makereference-1
        // focus: identifier: "kiyomizu"
        let proof = definitions.entities["EvidenceEntity"].makeReference(identifier: "kiyomizu")
        // endregion: makereference-1
        // region: anytransientappentity-2
        // focus: try result.value
        let result = try await definitions.intents["DraftCitation"].makeIntent(proof: proof).run()
        let draft: AnyTransientAppEntity = try result.value
        // endregion: anytransientappentity-2
        let wording: String = try draft.wording
        XCTAssertTrue(wording.contains("K-71"))
        // region: suggestedentities-3
        // focus: suggestedEntities()
        let issued = try await definitions.entities["CertificateEntity"].suggestedEntities()
        XCTAssertTrue(issued.isEmpty)
        // endregion: suggestedentities-3
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

enum F09E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run DeedmarkIntentTests → WitnessReferenceTests.\nThe proposed text contains K-71, and no certificate is issued."
    }
}
#endif
