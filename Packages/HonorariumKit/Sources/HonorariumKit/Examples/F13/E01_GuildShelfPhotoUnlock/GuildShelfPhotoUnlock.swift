import Foundation
import FoundationModels
import MultivitaminSupport

enum F13E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: languagemodelcapabilities-1
        // focus: ModelCheck.visual()
        let model = try ModelCheck.visual()
        // endregion: languagemodelcapabilities-1
        let session = LanguageModelSession(model: model)
        let shelf = try input.photo()
        let offer = Offering.mold
        let reply = try await session.respond {
            "Describe the visible molds, then say whether \(offer.title) fits. Say when there is too little evidence."
            // region: attachment-2
            // focus: Attachment(shelf)
            Attachment(shelf)
            // endregion: attachment-2
        }
        return "\(offer.venue) · suggestion only\n\(reply.content)"
    }
}
