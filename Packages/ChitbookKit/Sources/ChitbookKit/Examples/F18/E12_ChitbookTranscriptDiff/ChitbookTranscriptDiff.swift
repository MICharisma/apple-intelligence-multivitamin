import Foundation
import FoundationModels
import MultivitaminSupport

private func responseWords(_ transcript: Transcript) -> [String] {
    // region: transcript-1
    // focus: case .response
    transcript.flatMap { entry -> [String] in
        guard case .response(let reply) = entry else { return [] }
        return reply.segments.flatMap { segment -> [String] in
            guard case .text(let text) = segment else { return [] }
            return text.content.split(separator: " ").map(String.init)
        }
    // endregion: transcript-1
    }
}

enum F18E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let original = LanguageModelSession(model: BoardPreview(executorConfiguration: 4))
        let revision = LanguageModelSession(model: BoardPreview(executorConfiguration: try input.positiveAmount()))
        _ = try await original.respond(to: "Read the rack.")
        _ = try await revision.respond(to: "Read the rack.")
        // region: collectiondifference-2
        // focus: difference(from:
        let changes = responseWords(revision.transcript).difference(from: responseWords(original.transcript))
        // endregion: collectiondifference-2
        if changes.isEmpty { return "The two board counts agree." }
        return changes.map { change in
            switch change {
            case .insert(_, let word, _): "+ \(word)"
            case .remove(_, let word, _): "− \(word)"
            }
        }.joined(separator: "\n")
    }
}
