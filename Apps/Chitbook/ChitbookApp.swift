import AppIntents
import ChitbookKit
import SwiftUI

@main
struct ChitbookApp: App {
    var body: some Scene {
        WindowGroup { ChitbookKit.rootView() }
    }
}

struct ChitbookShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        // region: shortcut-05
        // focus: shortTitle: "Credit 24 sheets"
        AppShortcut(
            intent: CreditDampPack(),
            phrases: ["Log a mill shift with \(.applicationName)"],
            shortTitle: "Credit 24 sheets", systemImageName: "doc.on.doc"
        )
        // endregion: shortcut-05

        // region: shortcut-06
        // focus: Saldar fichas con \(.applicationName)
        AppShortcut(
            intent: MatchSecondCard(),
            phrases: ["Match card slips with \(.applicationName)",
                              "Saldar fichas con \(.applicationName)"],
            shortTitle: "Match cards", systemImageName: "rectangle.on.rectangle"
        )
        // endregion: shortcut-06

        // region: shortcut-12
        // focus: Lees de telling met \(.applicationName)
        AppShortcut(
            intent: SpeakBathTally(),
            phrases: ["Read the bath tally with \(.applicationName)",
                              "Lees de telling met \(.applicationName)"],
            shortTitle: "Read tally", systemImageName: "speaker.wave.2"
        )
        // endregion: shortcut-12
    }
}
