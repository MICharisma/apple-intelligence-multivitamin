import AppIntents
import Foundation
import MultivitaminSupport

enum F04E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appshortcut-1
        // focus: UnlockFingering.title
        let longTitle = String(localized: UnlockFingering.title)
        // endregion: appshortcut-1
        // region: systemimagename-2
        // focus: Offering.koto
        let pack = Offering.koto
        // endregion: systemimagename-2
        return "Advanced koto · \(longTitle)\n\(pack.venue) · \(pack.id)"
    }
}
