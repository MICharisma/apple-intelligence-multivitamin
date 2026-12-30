import Foundation
import FoundationModels
import MultivitaminSupport

enum F11E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let paragraphs = session.streamResponse(to: "Write two short paragraphs on composition and pacing. \(input.text)")
        var text = ""
        for try await snapshot in paragraphs {
            try Task.checkCancellation()
            text = snapshot.content
            input.progress(text)
        }
        return text
    }
}
