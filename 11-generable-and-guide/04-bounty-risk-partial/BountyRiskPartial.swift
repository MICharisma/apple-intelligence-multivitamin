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
        let updates = session.streamResponse(to: "Simulated Ethereum funding, Base payout. Describe a possible delay.",
                                             generating: PatchRisk.self, contextOptions: .init())
        var line = ""
        do {
            for try await item in updates {
                let from = item.content.funding ?? "…"
                let to = item.content.destination ?? "…"
                line = "\(from) → \(to)\n\(item.content.concern ?? "")"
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
