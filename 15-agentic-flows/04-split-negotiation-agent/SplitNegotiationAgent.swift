import Foundation
import FoundationModels
import MultivitaminSupport

struct BroadcastProfile: LanguageModelSession.DynamicProfile {
    let cloud: PrivateCloudComputeLanguageModel
    @SessionState var comparingFees = false

    var body: some DynamicProfile {
        if comparingFees {
            Profile { Instructions("Explain the fee units. Never convert msats to wei.") }
                .model(cloud).reasoningLevel(.moderate)
        } else {
            Profile { Instructions("Name the simulated radio funding and destination rails only.") }
                .onResponse { comparingFees = true }
        }
    }
}

enum F15E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try ModelCheck.local()
        let session = LanguageModelSession(profile: BroadcastProfile(cloud: try ModelCheck.cloud()))
        let routes = try await session.respond(to: Bounty.radio.confirmation)
        let quotes = [ChainID.lightning, .base].map(\.quote.summary).joined(separator: "\n")
        let memo = try await session.respond(to: "Contrast these simulated policies.\n\(quotes)")
        return "\(routes.content)\n\(quotes)\n\(memo.content)"
    }
}
