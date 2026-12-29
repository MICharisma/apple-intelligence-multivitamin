import AppIntents
import HonorariumKit
import SwiftUI

@main
struct HonorariumApp: App {
    var body: some Scene {
        WindowGroup { HonorariumKit.rootView() }
    }
}

struct HonorariumShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        // region: shortcut-01
        // focus: Dar gorjeta em Belém com \(.applicationName)
        AppShortcut(
            intent: TipBelemJar(),
            phrases: ["Tip the Belém jar with \(.applicationName)",
                              "Dar gorjeta em Belém com \(.applicationName)"],
            shortTitle: "Tip Belém", systemImageName: "cup.and.saucer"
        )
        // endregion: shortcut-01

        // region: shortcut-02
        // focus: shortTitle: "Advanced koto"
        AppShortcut(
            intent: UnlockFingering(),
            phrases: ["Open advanced koto in \(.applicationName)"],
            shortTitle: "Advanced koto", systemImageName: "music.quarternote.3"
        )
        // endregion: shortcut-02

        // region: shortcut-11
        // focus: TipKilnCrew()
        AppShortcut(
            intent: TipKilnCrew(),
            phrases: ["Tip the kiln with \(.applicationName)"],
            shortTitle: "Tip the kiln", systemImageName: "flame"
        )
        // endregion: shortcut-11
    }
}
