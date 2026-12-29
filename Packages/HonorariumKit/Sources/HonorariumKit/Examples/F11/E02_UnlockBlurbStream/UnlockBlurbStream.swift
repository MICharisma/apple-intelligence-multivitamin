import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct LessonBlurb {
    @Guide(description: "A three-word music lesson title") var heading: String
    @Guide(description: "One short sentence about crossing koto strings") var caption: String
}

enum F11E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        // region: streamresponse-1
        // focus: generating: LessonBlurb.self
        let stream = session.streamResponse(to: "Write shelf copy for a koto exercise.", generating: LessonBlurb.self)
        // endregion: streamresponse-1
        var text = ""
        for try await snapshot in stream {
            // region: partiallygenerated-2
            // focus: LessonBlurb.PartiallyGenerated
            let draft: LessonBlurb.PartiallyGenerated = snapshot.content
            text = [draft.heading, draft.caption].compactMap { $0 }.joined(separator: "\n")
            input.progress(text)
            // endregion: partiallygenerated-2
        }
        return text
    }
}
