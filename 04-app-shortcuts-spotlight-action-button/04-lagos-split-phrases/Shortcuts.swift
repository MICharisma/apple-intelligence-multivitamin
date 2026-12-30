import AppIntents
import HashpurseKit
import SwiftUI
#if canImport(LocalModels)
import LocalModels
#endif

@main
struct HashpurseApp: App {
    init() {
        #if canImport(LocalModels)
        DeskAdapters.install()
        #endif
    }

    var body: some Scene {
        WindowGroup { HashpurseKit.rootView() }
    }
}

struct HashpurseShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: PostBladeBounty(),
            phrases: ["Post the turbine hold with \(.applicationName)"],
            shortTitle: "Post Base hold", systemImageName: "gearshape.2"
        )

        AppShortcut(
            intent: ReadHostCut(),
            phrases: ["Ask \(.applicationName) for \(\.$host)",
                              "Check \(\.$chain) hosts in \(.applicationName)"],
            shortTitle: "Radio split", systemImageName: "radio"
        )

        AppShortcut(
            intent: ConfirmLoomRelease(),
            phrases: ["Check loom escrow with \(.applicationName)"],
            shortTitle: "Solana fee · 32 slots", systemImageName: "loom"
        )
    }
}
