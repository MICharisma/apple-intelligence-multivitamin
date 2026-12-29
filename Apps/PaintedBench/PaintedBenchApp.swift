import SwiftUI
import PaintedBenchKit
import MultivitaminCatalog
import MultivitaminSupport

@main
struct PaintedBenchApp: App {
    private let hostMegaApp: MegaAppID = PaintedBenchKit.megaApp

    var body: some Scene {
        WindowGroup {
            ScaffoldRootView(
                appName: PaintedBenchKit.displayName,
                tagline: "Identify and evaluate remarkable art and concepts"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }
    }
}
