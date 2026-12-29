import Foundation
import FoundationModels
import MultivitaminSupport

// region: languagemodel-1
// focus: struct BoardPreview: LanguageModel
struct BoardPreview: LanguageModel {
    let executorConfiguration: Int
    let capabilities = LanguageModelCapabilities([])

// endregion: languagemodel-1
    struct Executor: LanguageModelExecutor {
        let boards: Int
        init(configuration: Int) { boards = configuration }

        nonisolated(nonsending) func respond(
            to request: LanguageModelExecutorGenerationRequest,
            model: BoardPreview,
            streamingInto channel: LanguageModelExecutorGenerationChannel
        ) async throws {
            // region: languagemodelexecutor-2
            // focus: channel.send(.response
            let text = "Spruce yard · \(boards) boards"
            try Task.checkCancellation()
            await channel.send(.response(action: .appendText(text, tokenCount: 0)))
            // endregion: languagemodelexecutor-2
        }
    }
}

enum F16E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let local = BoardPreview(executorConfiguration: try input.positiveAmount())
        let session = LanguageModelSession(model: local)
        return try await session.respond(to: "Give Luc a board-count preview.").content
    }
}
