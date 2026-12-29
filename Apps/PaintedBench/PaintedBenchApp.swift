import AppIntents
import PaintedBenchKit
import SwiftUI
#if canImport(LocalModels)
import LocalModels
#endif

@main
struct PaintedBenchApp: App {
    init() {
        #if canImport(LocalModels)
        DeskAdapters.install()
        #endif
    }

    var body: some Scene {
        WindowGroup { PaintedBenchKit.rootView() }
    }
}

struct PaintedBenchShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        // region: shortcut-09
        // focus: \(\.$work)
        AppShortcut(
            intent: SetBenchWork(),
            phrases: ["Put \(\.$work) on \(.applicationName)"],
            shortTitle: "Bring to bench", systemImageName: "paintpalette"
        )
        // endregion: shortcut-09

        // region: shortcut-10
        // focus: systemImageName: "ear"
        AppShortcut(
            intent: RevisitArrangement(),
            phrases: ["Find listening notes in \(.applicationName)"],
            shortTitle: "Listening notes", systemImageName: "ear"
        )
        // endregion: shortcut-10
    }
}
