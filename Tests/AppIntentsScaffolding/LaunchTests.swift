import XCTest

final class LaunchTests: XCTestCase {
    @MainActor func testDeskAndFirstLesson() throws {
        let app = XCUIApplication()
        app.launch()
        let first = app.descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH %@", "F01E")).firstMatch
        XCTAssertTrue(first.waitForExistence(timeout: 12))
        let expected = [
            "F01E01": "€3", "F01E03": "Hellisheiði", "F01E05": "Chiara",
            "F01E07": "Aiko", "F01E09": "ALB-441"
        ]
        let fragment = try XCTUnwrap(expected[first.identifier])
        let button = app.buttons["run-example"]
        #if os(macOS)
        first.click()
        XCTAssertTrue(button.waitForExistence(timeout: 8))
        button.click()
        #else
        first.tap()
        XCTAssertTrue(button.waitForExistence(timeout: 8))
        button.tap()
        #endif
        let result = app.staticTexts["lesson-result"]
        XCTAssertTrue(result.waitForExistence(timeout: 8))
        #if os(macOS)
        XCTAssertTrue((result.value as? String ?? result.label).contains(fragment))
        #else
        XCTAssertTrue(result.label.contains(fragment))
        let sample = XCTAttachment(screenshot: app.screenshot())
        sample.name = "First lesson"
        sample.lifetime = .keepAlways
        add(sample)
        #endif
    }
}
