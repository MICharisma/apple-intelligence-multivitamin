import SwiftUI
import ChitbookKit
import MultivitaminCatalog
import MultivitaminSupport

@main
struct ChitbookApp: App {
    private let hostMegaApp: MegaAppID = ChitbookKit.megaApp

    var body: some Scene {
        WindowGroup {
            ScaffoldRootView(
                appName: ChitbookKit.displayName,
                tagline: "Internal ledger: credits, IOUs, simple settlements"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }
    }
}
