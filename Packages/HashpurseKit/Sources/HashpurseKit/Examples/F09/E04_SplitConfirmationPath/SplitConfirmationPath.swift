#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class RadioConsentTests: XCTestCase {
    @MainActor func testRadioConsent() async throws {
        let app = XCUIApplication()
        app.launch()
        let desk = app.descendants(matching: .any)["open-desk"]
        XCTAssertTrue(desk.waitForExistence(timeout: 8))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Hashpurse")
        // region: appintentstesting-1
        // focus: intents["SelectRadioSplit"]
        let inspect = definitions.intents["SelectRadioSplit"].makeIntent()
        // endregion: appintentstesting-1
        let start = try await inspect.run()
        let before: Int = try start.value
        XCTAssertEqual(before, 0)
        #if os(iOS)
        desk.tap()
        app.buttons["Post hold"].tap()
        app.buttons["Review as Adaeze"].tap()
        // region: xcuiapplication-2
        // focus: app.buttons["Keep hold"].tap()
        app.buttons["Keep hold"].tap()
        let declined = try await inspect.run()
        let afterCancel: Int = try declined.value
        XCTAssertEqual(afterCancel, 0)
        // endregion: xcuiapplication-2
        app.buttons["Review as Adaeze"].tap()
        // region: resolvedintentresult-3
        // focus: app.buttons["Release"].tap()
        app.buttons["Release"].tap()
        let accepted = try await inspect.run()
        let afterRelease: Int = try accepted.value
        XCTAssertEqual(afterRelease, 3)
        // endregion: resolvedintentresult-3
        #else
        desk.click()
        XCTAssertTrue(app.buttons["Post hold"].waitForExistence(timeout: 5))
        #endif
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct SelectRadioSplit: AppIntent {
    static let title: LocalizedStringResource = "Inspect the Lagos radio split"
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        Purse.shared.selected = Bounty.radio.id
        let rows = Purse.shared.entries.filter { $0.bounty == Bounty.radio.id }
        return .result(value: rows.count)
    }
}

enum F09E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run HashpurseIntentTests → RadioConsentTests.\nOn iPhone, cancelling leaves zero transfers. Approval creates one simulated Lightning invoice and two Base legs."
    }
}
#endif
