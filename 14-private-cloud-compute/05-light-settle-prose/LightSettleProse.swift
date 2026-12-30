import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.cloud()
        let style = ContextOptions(reasoningLevel: .light)
        let session = LanguageModelSession(model: model)
        let note = try await session.respond(to: "In one plain sentence, say that 24 Fabriano sheets went out and all 24 came back.",
                                            options: .init(maximumResponseTokens: 96),
                                            contextOptions: style)
        return "Draft · \(note.content)"
    }
}
