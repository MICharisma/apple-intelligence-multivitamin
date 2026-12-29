import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: privatecloudcomputelanguagemodel-1
        // focus: PrivateCloudComputeLanguageModel()
        let model = PrivateCloudComputeLanguageModel()
        // endregion: privatecloudcomputelanguagemodel-1
        guard model.isAvailable, !model.quotaUsage.isLimitReached else {
            return "Keep the Kyoto notes locally until Private Cloud Compute is available."
        }
        let session = LanguageModelSession(model: model, instructions: "Write for koto students. Promise no access or purchase.")
        // region: contextoptions-2
        // focus: reasoningLevel: .deep
        let reply = try await session.respond(to: "Write a three-paragraph guide to \(Offering.koto.title). \(input.text)",
                                             contextOptions: .init(reasoningLevel: .deep))
        // endregion: contextoptions-2
        return reply.content
    }
}
