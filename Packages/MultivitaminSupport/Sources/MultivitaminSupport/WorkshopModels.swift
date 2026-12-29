import FoundationModels

/// Set by the optional LocalModels package only when a model directory is bundled.
@MainActor public enum WorkshopModels {
    public typealias Loader = @MainActor @Sendable () async throws -> any LanguageModel
    public static var mlx: Loader?
    public static var coreAI: Loader?
}
