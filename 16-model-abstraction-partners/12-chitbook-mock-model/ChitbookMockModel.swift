import Foundation
import FoundationModels
import MultivitaminSupport

struct BoardPreview: LanguageModel {
    let executorConfiguration: Int
    let capabilities = LanguageModelCapabilities([])

    struct Executor: LanguageModelExecutor {
        let boards: Int
        init(configuration: Int) { boards = configuration }

        nonisolated(nonsending) func respond(
            to request: LanguageModelExecutorGenerationRequest,
            model: BoardPreview,
            streamingInto channel: LanguageModelExecutorGenerationChannel
        ) async throws {
            let text = "Spruce yard · \(boards) boards"
            try Task.checkCancellation()
            await channel.send(.response(action: .appendText(text, tokenCount: 0)))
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
