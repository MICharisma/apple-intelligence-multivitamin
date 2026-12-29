import Testing
@testable import ChitbookKit
import MultivitaminCatalog

@Test func kitAnchorsExpectedMegaApp() {
    #expect(ChitbookKit.megaApp == MegaAppID.chitbook)
    #expect(ChitbookKit.displayName == "Chitbook")
}
