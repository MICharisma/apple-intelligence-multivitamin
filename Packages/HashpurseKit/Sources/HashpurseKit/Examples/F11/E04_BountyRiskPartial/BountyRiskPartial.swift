import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct PatchRisk {
    @Guide(.anyOf(["ethereum", "base"])) var funding: String
    @Guide(.anyOf(["ethereum", "base"])) var destination: String
    @Guide(description: "One uncertainty about simulated confirmation delays") var concern: String
}

enum F11E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        // region: streamresponse-1
        // focus: PatchRisk.self
        let updates = session.streamResponse(to: "Simulated Ethereum funding, Base payout. Describe a possible delay.",
                                             generating: PatchRisk.self, contextOptions: .init())
        // endregion: streamresponse-1
        var line = ""
        do {
            for try await item in updates {
                // region: partiallygenerated-2
                // focus: item.content.funding ??
                let from = item.content.funding ?? "…"
                let to = item.content.destination ?? "…"
                line = "\(from) → \(to)\n\(item.content.concern ?? "")"
                // endregion: partiallygenerated-2
                input.progress(line)
            }
        } catch LanguageModelError.guardrailViolation {
            return "No generated assessment. Check the simulator.\n" + Bounty.patch.confirmation
        } catch LanguageModelError.refusal {
            return "Review the rails by hand. No risk note was generated."
        }
        return line
    }
}
