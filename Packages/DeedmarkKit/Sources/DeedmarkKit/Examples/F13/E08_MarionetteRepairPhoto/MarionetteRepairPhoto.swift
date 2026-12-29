import Foundation
import FoundationModels
import MultivitaminSupport

enum F13E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        // region: attachment-label-1
        // focus: .label("repair")
        let wrist = Attachment(try input.photo(0)).label("repair")
        // endregion: attachment-label-1
        // region: attachment-label-2
        // focus: .label("thread")
        let messages = Attachment(try input.photo(1)).label("thread")
        // endregion: attachment-label-2
        let answer = try await session.respond {
            wrist
            messages
            "Describe the joint in repair and the written claim in thread separately. Name one missing piece of evidence."
        }
        return "For workshop review only\n\(answer.content)"
    }
}
