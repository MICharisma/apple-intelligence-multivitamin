import Foundation
import FoundationModels
import MultivitaminSupport

enum F13E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.visual()
        let session = LanguageModelSession(model: model)
        let shelf = try input.photo()
        let offer = Offering.mold
        let reply = try await session.respond {
            "Describe the visible molds, then say whether \(offer.title) fits. Say when there is too little evidence."
            Attachment(shelf)
        }
        return "\(offer.venue) · suggestion only\n\(reply.content)"
    }
}
