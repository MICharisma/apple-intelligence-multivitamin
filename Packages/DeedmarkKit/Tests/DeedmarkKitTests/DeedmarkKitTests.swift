import Testing
@testable import DeedmarkKit
import MultivitaminCatalog

@Test func kitAnchorsExpectedMegaApp() {
    #expect(DeedmarkKit.megaApp == MegaAppID.deedmark)
    #expect(DeedmarkKit.displayName == "Deedmark")
}
