import Foundation
import FoundationModels
import MultivitaminSupport

extension SessionPropertyValues {
    @SessionPropertyEntry var disputeOpen = false
}

struct LoomProfile: LanguageModelSession.DynamicProfile {
    @SessionProperty(\.disputeOpen) var dispute
    let reviewer: PrivateCloudComputeLanguageModel

    var body: some DynamicProfile {
        if dispute {
            Profile { Instructions("Explain this simulated fee and slot policy without initiating any action.") }
                .model(reviewer).reasoningLevel(.moderate)
        } else {
            Profile { Instructions("Call LoomHold once to check the Solana status."); LoomHold() }
        }
    }
}

enum F15E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try ModelCheck.local()
        let session = LanguageModelSession(profile: LoomProfile(reviewer: PrivateCloudComputeLanguageModel()))
        let chain = Bounty.loom.funding.chain
        let state = try await LoomHold().call(arguments: .init(chain: chain.rawValue))
        let status = try await session.respond(to: "What is the simulation status of the loom repair?")
        guard chain == .solana, state.state == "pending" else { return "Simulator · \(state.state)\n\(status.content)" }
        _ = try ModelCheck.cloud()
        session.properties.disputeOpen = true
        let answer = try await session.respond(to: "Why is this still pending? \(chain.quote.summary)")
        return "Simulator · \(state.state)\n\(answer.content)"
    }
}
