import Testing
@testable import PaintedBenchKit
import MultivitaminCatalog

@Test func kitAnchorsExpectedMegaApp() {
    #expect(PaintedBenchKit.megaApp == MegaAppID.paintedBench)
    #expect(PaintedBenchKit.displayName == "Painted Bench")
}
