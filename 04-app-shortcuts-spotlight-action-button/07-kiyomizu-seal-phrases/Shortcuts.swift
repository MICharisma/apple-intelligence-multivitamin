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
        AppShortcut(
            intent: SealDawnSweep(),
            phrases: ["Seal the dawn sweep in \(.applicationName)",
                              "Ask \(.applicationName) to certify the swept path"],
            shortTitle: "Seal dawn sweep", systemImageName: "sunrise"
        )

        AppShortcut(
            intent: CheckLatestReport(),
            phrases: ["Check the latest report in \(.applicationName)"],
            shortTitle: "Review agent report", systemImageName: "doc.text.magnifyingglass"
        )
    }
}
