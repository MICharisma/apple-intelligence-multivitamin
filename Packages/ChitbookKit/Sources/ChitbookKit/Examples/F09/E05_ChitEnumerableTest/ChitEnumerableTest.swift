#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class OpenRackTests: XCTestCase {
    @MainActor func testOpenRack() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Chitbook")
        // region: intentdefinitions-1
        // focus: intents["CreditDampPack"]
        let rack = definitions.intents["CreditDampPack"]
        // endregion: intentdefinitions-1
        _ = try await rack.makeIntent(sheets: 17).run()
        // region: allentities-2
        // focus: allEntities()
        let marks = try await definitions.entities["OpenSheet"].allEntities()
        // endregion: allentities-2
        XCTAssertEqual(marks.count, 1)
        // region: anyappentity-3
        // focus: try item.sheets
        let item = try XCTUnwrap(marks.first)
        let count: Int = try item.sheets
        XCTAssertEqual(count, 17)
        // endregion: anyappentity-3
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct OpenSheet: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Open mill slip")
    static let defaultQuery = OpenSheets()
    let id: String
    @Property(title: "Sheets") var sheets: Int
    var displayRepresentation: DisplayRepresentation { .init(title: "\(sheets) sheets") }
    init(_ mark: Chit) { id = mark.id; sheets = mark.amount }
}

struct OpenSheets: EnumerableEntityQuery {
    @MainActor func allEntities() async throws -> [OpenSheet] {
        Ledger.shared.open(at: .mill).map(OpenSheet.init)
    }
    func entities(for identifiers: [String]) async throws -> [OpenSheet] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }
}

enum F09E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run ChitbookIntentTests → OpenRackTests.\nOne open rack should contain exactly 17 sheets."
    }
}
#endif
