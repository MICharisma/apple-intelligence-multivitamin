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
        AppShortcut(
            intent: CreditDampPack(),
            phrases: ["Log a mill shift with \(.applicationName)"],
            shortTitle: "Credit 24 sheets", systemImageName: "doc.on.doc"
        )

        AppShortcut(
            intent: MatchSecondCard(),
            phrases: ["Match card slips with \(.applicationName)",
                              "Saldar fichas con \(.applicationName)"],
            shortTitle: "Match cards", systemImageName: "rectangle.on.rectangle"
        )

        AppShortcut(
            intent: SpeakBathTally(),
            phrases: ["Read the bath tally with \(.applicationName)",
                              "Lees de telling met \(.applicationName)"],
            shortTitle: "Read tally", systemImageName: "speaker.wave.2"
        )
    }
}
