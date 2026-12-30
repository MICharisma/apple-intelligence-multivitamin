import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let copies = try input.positiveAmount(limit: 200)
        let table = Array(repeating: Bounty.loom.funding.chain.quote.summary, count: copies).joined(separator: "\n")
        let model = try ModelCheck.local()
        let request = Prompt("Explain this repeated simulated quote once. Preserve the fee and the depth.\n\(table)")
        let tokens = try await model.tokenCount(for: request)
        guard model.contextSize - tokens >= 512 else {
            return "\(tokens) of \(model.contextSize) tokens. Send fewer rows."
        }
        let session = LanguageModelSession(model: model)
        let answer = try await session.respond(to: request, options: GenerationOptions(maximumResponseTokens: 160))
        return "\(tokens) input tokens\n\(answer.content)"
    }
}
