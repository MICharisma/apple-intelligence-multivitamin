#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class BackstageGateTests: XCTestCase {
    @MainActor func testBackstageGate() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Honorarium")
        let receipts = definitions.entities["ReceiptEntity"]
        let seats = try await receipts.entities(identifiers: ["capetown.districtsix.member.yearly"])
        XCTAssertTrue(seats.isEmpty)
        do {
            _ = try await definitions.intents["ReadBackstageList"].makeIntent().run()
            XCTFail("A fresh wallet reached the setlist.")
        } catch {
            XCTAssertTrue(error.localizedDescription.contains("membership"), error.localizedDescription)
        }
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct ReadBackstageList: AppIntent {
    static let title: LocalizedStringResource = "Read the District Six member setlist"
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        await VenueDesk.shared.refresh()
        guard VenueDesk.shared.entitlements.contains(Offering.member.id) else {
            throw DeskError("A current District Six membership is required.")
        }
        return .result(value: "Late room · guitar answers and horn breaks")
    }
}

enum F09E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HonorariumIntentTests → BackstageGateTests.\nWith no local District Six membership, backstage access should fail."
    }
}
#endif
