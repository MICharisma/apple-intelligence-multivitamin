import AppIntents
import Foundation
import MultivitaminSupport

enum F04E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let full = String(localized: SpeakBathTally.title)
        return "\(full) · Lees de telling met Chitbook\n\(SpeakBathTally.line)"
    }
}
