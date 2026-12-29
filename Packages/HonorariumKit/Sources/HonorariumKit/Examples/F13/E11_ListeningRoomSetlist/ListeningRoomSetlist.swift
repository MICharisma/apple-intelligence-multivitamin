import Foundation
import FoundationModels
import MultivitaminSupport

enum F13E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual(),
                                           instructions: "Transcribe only the heading of the setlist. Return unknown if unclear.")
        let setlist = try input.photo()
        // region: attachment-1
        // focus: Attachment(setlist)
        let line = try await session.respond {
            "What is the heading?"
            Attachment(setlist)
        // endregion: attachment-1
        }.content
        // region: prompt-2
        // focus: localizedStandardContains("District Six")
        guard line.localizedStandardContains("District Six") else { return "Check the heading · \(line)" }
        let benefit = Offering.setlist
        return "\(line)\nAsk the host about \(benefit.title)."
        // endregion: prompt-2
    }
}
