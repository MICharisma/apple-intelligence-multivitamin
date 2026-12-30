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
        let rack = definitions.intents["CreditDampPack"]
        _ = try await rack.makeIntent(sheets: 17).run()
        let marks = try await definitions.entities["OpenSheet"].allEntities()
        XCTAssertEqual(marks.count, 1)
        let item = try XCTUnwrap(marks.first)
        let count: Int = try item.sheets
        XCTAssertEqual(count, 17)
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
