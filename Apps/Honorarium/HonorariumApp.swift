import SwiftUI
import HonorariumKit
import MultivitaminCatalog
import MultivitaminSupport

@main
struct HonorariumApp: App {
    private let hostMegaApp: MegaAppID = HonorariumKit.megaApp

    var body: some Scene {
        WindowGroup {
            ScaffoldRootView(
                appName: HonorariumKit.displayName,
                tagline: "StoreKit tips, tiers, unlock packs, entitlements"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }
    }
}
