import Foundation
import FoundationModels
import MultivitaminSupport

@MainActor func printRoomCopy(available: Bool, remote: () async throws -> String, local: () async throws -> String) async throws -> String {
    // region: isavailable-1
    // focus: guard available
    guard available else { return try await local() }
    // endregion: isavailable-1
    do { return try await remote() }
    // region: networkfailure-2
    // focus: .networkFailure
    catch PrivateCloudComputeLanguageModel.Error.networkFailure {
        return try await local()
    }
    // endregion: networkfailure-2
}

enum F14E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = PrivateCloudComputeLanguageModel()
        let prompt = "Rewrite this as a short print-room IOU, preserving hours and names. \(input.text)"
        return try await printRoomCopy(available: model.isAvailable && !model.quotaUsage.isLimitReached) {
            try await "Cloud · " + LanguageModelSession(model: model).respond(to: prompt, contextOptions: .init()).content
        } local: {
            try await "On device · " + LanguageModelSession(model: try ModelCheck.local()).respond(to: prompt).content
        }
    }
}
