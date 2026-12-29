import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct ExtraHour {
    @Guide(description: "Does the slip explicitly name an extra fiddle hour?") var confirmed: Bool
    var visibleWords: String
}

enum F13E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        // region: attachment-label-1
        // focus: .label("teacher-slip")
        let slip = Attachment(try input.photo()).label("teacher-slip")
        // endregion: attachment-label-1
        let suggestion = try await session.respond(generating: ExtraHour.self) {
            "Read the slip. The visitor remembers this, but it may be wrong: \(input.text)"
            slip
        }.content
        // region: generable-2
        // focus: suggestion.confirmed
        let offer = suggestion.confirmed ? Offering.fiddle.title : "Check the entry with the teacher"
        // endregion: generable-2
        return "\(suggestion.visibleWords)\n\(offer)"
    }
}
