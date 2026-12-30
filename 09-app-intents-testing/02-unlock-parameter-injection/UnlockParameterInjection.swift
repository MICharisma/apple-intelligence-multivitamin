#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class PackReferenceTests: XCTestCase {
    @MainActor func testPackReference() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Honorarium")
        let packs = definitions.entities["OfferingEntity"]
        let pack = packs.makeReference(identifier: "kyoto.koto.fingering.advanced")
        var check = definitions.intents["IdentifyUnlock"].makeIntent()
        check.pack = pack
        let result = try await check.run()
        let item: String = try result.value
        XCTAssertEqual(item, "Kyoto · Advanced fingering")
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct IdentifyUnlock: AppIntent {
    static let title: LocalizedStringResource = "Read an unlock pack label"
    @Parameter(title: "Pack") var pack: OfferingEntity
    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        guard Offering.catalog.contains(where: { $0.kind == .packs && $0.id == pack.id }) else {
            throw DeskError("Select an unlock pack.")
        }
        return .result(value: "\(pack.venue) · \(pack.title)")
    }
}

enum F09E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumIntentTests → PackReferenceTests.\nThe resolved item should be Kyoto’s advanced fingering pack."
    }
}
#endif
