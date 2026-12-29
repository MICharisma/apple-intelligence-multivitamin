import FoundationModels

/// A fixed local response for the partner exercises. No provider credentials,
/// weight downloads or network endpoints are needed to test the app boundary.
public struct ReplayModel: LanguageModel {
    public let executorConfiguration: String
    public var capabilities: LanguageModelCapabilities { .init([.guidedGeneration]) }

    public init(_ response: String) { executorConfiguration = response }
    public init<T: Generable>(value: T) { self.init(value.generatedContent.jsonString) }

    public struct Executor: LanguageModelExecutor {
        let reply: String
        public init(configuration: String) { reply = configuration }

        public nonisolated(nonsending) func respond(
            to request: LanguageModelExecutorGenerationRequest,
            model: ReplayModel,
            streamingInto channel: LanguageModelExecutorGenerationChannel
        ) async throws {
            try Task.checkCancellation()
            await channel.send(.response(action: .appendText(reply, tokenCount: 0)))
        }
    }
}
