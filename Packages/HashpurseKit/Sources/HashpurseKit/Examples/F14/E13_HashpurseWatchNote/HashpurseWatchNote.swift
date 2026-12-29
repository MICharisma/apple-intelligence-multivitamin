import Foundation
import FoundationModels
import MultivitaminSupport

// region: privatecloudcomputelanguagemodel-1
// focus: @available(watchOS 27.0
@available(watchOS 27.0, *)
// endregion: privatecloudcomputelanguagemodel-1
private func wristSummary(_ rails: [String], model: PrivateCloudComputeLanguageModel) async throws -> String {
    let session = LanguageModelSession(model: model)
    // region: generationoptions-2
    // focus: maximumResponseTokens: 48
    let result = try await session.respond(to: "One short line about these simulated hold states: \(rails.joined(separator: ", ")).",
                                          options: .init(maximumResponseTokens: 48))
    // endregion: generationoptions-2
    return result.content
}

enum F14E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let desk = Purse.shared
        let holds = [Bounty.ferry, .patch].map { bounty in
            "\(bounty.funding.chain.rawValue) · \(desk.isSettled(bounty) ? "settled" : "not settled")"
        }
        return try await wristSummary(holds, model: ModelCheck.cloud())
    }
}
