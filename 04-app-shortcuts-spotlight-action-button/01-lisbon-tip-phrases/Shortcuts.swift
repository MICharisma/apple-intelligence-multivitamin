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
        AppShortcut(
            intent: TipBelemJar(),
            phrases: ["Tip the Belém jar with \(.applicationName)",
                              "Dar gorjeta em Belém com \(.applicationName)"],
            shortTitle: "Tip Belém", systemImageName: "cup.and.saucer"
        )

        AppShortcut(
            intent: UnlockFingering(),
            phrases: ["Open advanced koto in \(.applicationName)"],
            shortTitle: "Advanced koto", systemImageName: "music.quarternote.3"
        )

        AppShortcut(
            intent: TipKilnCrew(),
            phrases: ["Tip the kiln with \(.applicationName)"],
            shortTitle: "Tip the kiln", systemImageName: "flame"
        )
    }
}
