import Foundation
import FoundationModels
import MultivitaminSupport

@MainActor func counterCopy(cloud: () async throws -> String, local: () async throws -> String) async throws -> String {
    do {
        return try await cloud()
    } catch PrivateCloudComputeLanguageModel.Error.quotaLimitReached {
        return try await local()
    }
}

enum F14E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let prompt = "Write a short thank-you to the Belém pastry crew for an optional tip."
        return try await counterCopy {
            let session = LanguageModelSession(model: try ModelCheck.cloud())
            return try await "Cloud · " + session.respond(to: prompt).content
        } local: {
            let session = LanguageModelSession(model: try ModelCheck.local())
            return try await "On device · " + session.respond(to: prompt).content
        }
    }
}
