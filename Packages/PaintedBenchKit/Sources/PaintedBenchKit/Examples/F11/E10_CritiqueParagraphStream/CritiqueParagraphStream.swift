import Foundation
import FoundationModels
import MultivitaminSupport

enum F11E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        // region: streamresponse-1
        // focus: streamResponse(to:
        let paragraphs = session.streamResponse(to: "Write two short paragraphs on composition and pacing. \(input.text)")
        // endregion: streamresponse-1
        var text = ""
        // region: responsestream-2
        // focus: snapshot.content
        for try await snapshot in paragraphs {
            try Task.checkCancellation()
            text = snapshot.content
            input.progress(text)
        }
        // endregion: responsestream-2
        return text
    }
}
