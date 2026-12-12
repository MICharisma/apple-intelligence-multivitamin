import SwiftUI
import DeedmarkKit
import MultivitaminCatalog
import MultivitaminSupport

@main
struct DeedmarkApp: App {
    private let hostMegaApp: MegaAppID = DeedmarkKit.megaApp

    var body: some Scene {
        WindowGroup {
            ScaffoldRootView(
                appName: DeedmarkKit.displayName,
                tagline: "Certificates as rewards, backed by evidenced deeds"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }
    }
}
