import SwiftUI
import HashpurseKit
import MultivitaminCatalog
import MultivitaminSupport

@main
struct HashpurseApp: App {
    private let hostMegaApp: MegaAppID = HashpurseKit.megaApp

    var body: some Scene {
        WindowGroup {
            ScaffoldRootView(
                appName: HashpurseKit.displayName,
                tagline: "Simulated multi-chain bounties, splits, and payouts"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }
    }
}
