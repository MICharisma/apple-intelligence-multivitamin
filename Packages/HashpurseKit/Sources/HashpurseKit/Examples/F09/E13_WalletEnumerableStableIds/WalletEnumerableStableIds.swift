#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class WalletIdentityTests: XCTestCase {
    @MainActor func testWalletIdentity() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Hashpurse")
        let wallets = definitions.entities["WalletEntity"]
        let children = definitions.entities["WalletDestination"]
        // region: allentities-1
        // focus: wallets.allEntities()
        let a = try await wallets.allEntities().map(\.identifier.instanceIdentifier)
        let b = try await children.allEntities().map(\.identifier.instanceIdentifier)
        // endregion: allentities-1
        XCTAssertEqual(Set(a), ["Reykjavík", "Wellington"])
        XCTAssertEqual(Set(b).count, 4)
        // region: xcuiapplication-2
        // focus: app.terminate()
        app.terminate()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        // endregion: xcuiapplication-2
        // region: entities-identifiers-3
        // focus: identifiers: b
        let again = try await wallets.entities(identifiers: a)
        let addresses = try await children.entities(identifiers: b)
        XCTAssertEqual(Set(again.map(\.identifier.instanceIdentifier)), Set(a))
        XCTAssertEqual(Set(addresses.map(\.identifier.instanceIdentifier)), Set(b))
        // endregion: entities-identifiers-3
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct WalletDestination: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated wallet destination")
    static let defaultQuery = WalletDestinations()
    let address: ChainAddress
    var id: String { address.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(address.nickname) · \(address.chain.rawValue)") }
}

struct WalletDestinations: EnumerableEntityQuery {
    func allEntities() async throws -> [WalletDestination] {
        try await WalletShelf().allEntities().flatMap(\.addresses).map(WalletDestination.init)
    }
    func entities(for identifiers: [String]) async throws -> [WalletDestination] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }
}

enum F09E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HashpurseIntentTests → WalletIdentityTests.\nBoth wallet IDs and all four chain-scoped destination IDs should survive a relaunch."
    }
}
#endif
