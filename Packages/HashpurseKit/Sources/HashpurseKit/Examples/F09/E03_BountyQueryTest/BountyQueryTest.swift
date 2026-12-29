#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class BaseBladeTests: XCTestCase {
    @MainActor func testBaseBlade() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Hashpurse")
        // region: entitystringquery-1
        // focus: entities(matching: "Base blade")
        let matches = try await definitions.entities["SearchableHold"].entities(matching: "Base blade")
        // endregion: entitystringquery-1
        XCTAssertEqual(matches.count, 1)
        // region: anyappentity-2
        // focus: identifier.instanceIdentifier
        let hold = try XCTUnwrap(matches.first)
        XCTAssertEqual(hold.identifier.instanceIdentifier, "bounty.hellisheidi.blade-19")
        // endregion: anyappentity-2
        let wrong = try await definitions.entities["SearchableHold"].entities(matching: "Solana blade")
        XCTAssertTrue(wrong.isEmpty)
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct SearchableHold: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated funding hold")
    static let defaultQuery = HoldSearch()
    let plan: Bounty
    var id: String { plan.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(plan.title) · \(plan.funding.chain.rawValue)") }
}

struct HoldSearch: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [SearchableHold] {
        Bounty.all.filter { identifiers.contains($0.id) }.map(SearchableHold.init)
    }
    func entities(matching string: String) async throws -> [SearchableHold] {
        let parts = string.split(whereSeparator: \.isWhitespace)
        return Bounty.all.filter { item in
            let label = "\(item.funding.chain.rawValue) \(item.title)"
            return !parts.isEmpty && parts.allSatisfy { label.localizedStandardContains(String($0)) }
        }.map(SearchableHold.init)
    }
}

enum F09E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HashpurseIntentTests → BaseBladeTests.\nBase blade finds one hold. Solana blade finds none."
    }
}
#endif
