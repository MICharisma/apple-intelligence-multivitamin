import AppIntents
import DeedmarkKit
import SwiftUI

@main
struct DeedmarkApp: App {
    var body: some Scene {
        WindowGroup { DeedmarkKit.rootView() }
    }
}

struct DeedmarkShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        // region: shortcut-07
        // focus: Ask \(.applicationName) to certify
        AppShortcut(
            intent: SealDawnSweep(),
            phrases: ["Seal the dawn sweep in \(.applicationName)",
                              "Ask \(.applicationName) to certify the swept path"],
            shortTitle: "Seal dawn sweep", systemImageName: "sunrise"
        )
        // endregion: shortcut-07

        // region: shortcut-08
        // focus: CheckLatestReport()
        AppShortcut(
            intent: CheckLatestReport(),
            phrases: ["Check the latest report in \(.applicationName)"],
            shortTitle: "Review agent report", systemImageName: "doc.text.magnifyingglass"
        )
        // endregion: shortcut-08
    }
}
