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
        // region: shortcut-03
        // focus: intent: PostBladeBounty()
        AppShortcut(
            intent: PostBladeBounty(),
            phrases: ["Post the turbine hold with \(.applicationName)"],
            shortTitle: "Post Base hold", systemImageName: "gearshape.2"
        )
        // endregion: shortcut-03

        // region: shortcut-04
        // focus: \(\.$host)
        AppShortcut(
            intent: ReadHostCut(),
            phrases: ["Ask \(.applicationName) for \(\.$host)",
                              "Check \(\.$chain) hosts in \(.applicationName)"],
            shortTitle: "Radio split", systemImageName: "radio"
        )
        // endregion: shortcut-04

        // region: shortcut-13
        // focus: shortTitle: "Solana fee · 32 slots"
        AppShortcut(
            intent: ConfirmLoomRelease(),
            phrases: ["Check loom escrow with \(.applicationName)"],
            shortTitle: "Solana fee · 32 slots", systemImageName: "loom"
        )
        // endregion: shortcut-13
    }
}
