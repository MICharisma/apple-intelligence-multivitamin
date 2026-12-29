import AppIntents
import Foundation
import MultivitaminSupport

enum F04E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appshortcutsprovider-1
        // focus: SpeakBathTally.title
        let full = String(localized: SpeakBathTally.title)
        // endregion: appshortcutsprovider-1
        // region: appshortcutphrase-2
        // focus: SpeakBathTally.line
        return "\(full) · Lees de telling met Chitbook\n\(SpeakBathTally.line)"
        // endregion: appshortcutphrase-2
    }
}
