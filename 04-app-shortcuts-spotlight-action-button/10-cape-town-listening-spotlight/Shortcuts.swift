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
        AppShortcut(
            intent: SetBenchWork(),
            phrases: ["Put \(\.$work) on \(.applicationName)"],
            shortTitle: "Bring to bench", systemImageName: "paintpalette"
        )

        AppShortcut(
            intent: RevisitArrangement(),
            phrases: ["Find listening notes in \(.applicationName)"],
            shortTitle: "Listening notes", systemImageName: "ear"
        )
    }
}
