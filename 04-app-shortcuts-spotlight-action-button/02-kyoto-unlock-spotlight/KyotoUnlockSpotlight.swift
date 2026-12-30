import AppIntents
import Foundation
import MultivitaminSupport

enum F04E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let longTitle = String(localized: UnlockFingering.title)
        let pack = Offering.koto
        return "Advanced koto · \(longTitle)\n\(pack.venue) · \(pack.id)"
    }
}
