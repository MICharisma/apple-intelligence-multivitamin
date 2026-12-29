#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class PairReferencesTests: XCTestCase {
    @MainActor func testPairReferences() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Chitbook")
        let chits = definitions.entities["ChitEntity"]
        // region: makereference-1
        // focus: "card-1"
        let first = chits.makeReference(identifier: "card-1")
        let second = chits.makeReference(identifier: "card-2")
        // endregion: makereference-1
        // region: makeintent-2
        // focus: makeIntent(credit: first, debt: second)
        let settlement = definitions.intents["SettleCardsByReference"]
        let result = try await settlement.makeIntent(credit: first, debt: second).run()
        // endregion: makeintent-2
        let message: String = try result.value
        XCTAssertTrue(message.contains("2 cards"))
        // region: allentities-3
        // focus: allEntities()
        let remaining = try await definitions.entities["PairSettlement"].allEntities()
        XCTAssertTrue(remaining.isEmpty)
        // endregion: allentities-3
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct SettleCardsByReference: AppIntent {
    static let title: LocalizedStringResource = "Close a matched Lucanas pair"
    static let isDiscoverable = false
    @Parameter(title: "Credit") var credit: ChitEntity
    @Parameter(title: "IOU") var debt: ChitEntity

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        guard credit.mark.workshop == .shearing, credit.mark.amount > 0 else {
            throw DeskError("Choose a positive Lucanas card first.")
        }
        return .result(value: try Ledger.shared.settle(credit.id, against: debt.id))
    }
}

enum F09E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookIntentTests → PairReferencesTests.\nThe two-card receipt should arrive and the Lucanas picker should be empty."
    }
}
#endif
