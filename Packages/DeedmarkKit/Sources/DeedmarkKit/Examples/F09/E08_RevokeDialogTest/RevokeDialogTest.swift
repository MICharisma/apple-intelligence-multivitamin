#if INTENT_TESTS
import AppIntents
import AppIntentsTesting
import XCTest

final class WithdrawalWordingTests: XCTestCase {
    @MainActor func testWithdrawalWording() async throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.descendants(matching: .any)["open-desk"].waitForExistence(timeout: 10))
        let definitions = IntentDefinitions(bundleIdentifier: "studio.micharisma.Deedmark")
        // region: makeintent-1
        // focus: reason: "Duplicate log"
        let preview = definitions.intents["PreviewWithdrawal"]
        let reply = try await preview.makeIntent(reference: "accra-1", reason: "Duplicate log").run()
        // endregion: makeintent-1
        // region: resolvedintentresult-2
        // focus: try reply.value
        let wording: String = try reply.value
        XCTAssertEqual(wording, "Withdraw accra-1 from the register? Duplicate log")
        // endregion: resolvedintentresult-2
    }
}
#else
import AppIntents
import Foundation
import MultivitaminSupport

struct PreviewWithdrawal: AppIntent {
    static let title: LocalizedStringResource = "Preview a withdrawal question"
    @Parameter(title: "Seal reference") var reference: String
    @Parameter(title: "Reason") var reason: String

    static func question(_ id: String, reason: String) -> String {
        "Withdraw \(id) from the register? \(reason)"
    }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        .result(value: Self.question(reference, reason: reason))
    }
}

enum F09E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        "In Xcode, run DeedmarkIntentTests → WithdrawalWordingTests.\nThe withdrawal question should include accra-1 and Duplicate log."
    }
}
#endif
