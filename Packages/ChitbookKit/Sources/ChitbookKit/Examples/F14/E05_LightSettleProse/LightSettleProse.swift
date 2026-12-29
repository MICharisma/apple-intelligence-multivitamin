import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.cloud()
        // region: contextoptions-1
        // focus: .light
        let style = ContextOptions(reasoningLevel: .light)
        // endregion: contextoptions-1
        let session = LanguageModelSession(model: model)
        // region: generationoptions-2
        // focus: maximumResponseTokens: 96
        let note = try await session.respond(to: "In one plain sentence, say that 24 Fabriano sheets went out and all 24 came back.",
                                            options: .init(maximumResponseTokens: 96),
                                            contextOptions: style)
        // endregion: generationoptions-2
        return "Draft · \(note.content)"
    }
}
