import Foundation
import FoundationModels
import MultivitaminSupport

func bladeDossier(rounds: Int) -> String {
    let readings = (1...rounds).map { i in
        "Survey \(i) · blade 19 · sector \(i % 16) · seam \(i.isMultiple(of: 2) ? "north" : "south") · \(i == 143 ? "missing photo" : "photo logged")"
    }
    // region: prompt-1
    // focus: ChainID.base.quote.summary
    let fees = [ChainID.base.quote.summary, ChainID.ethereum.quote.summary]
    // endregion: prompt-1
    return (readings + fees).joined(separator: "\n")
}

enum F14E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.cloud()
        // region: contextsize-2
        // focus: try await model.contextSize
        let window = try await model.contextSize
        // endregion: contextsize-2
        let rounds = min(640, max(1, (window - 4_096) / 44))
        let dossier = bladeDossier(rounds: rounds)
        let session = LanguageModelSession(model: model)
        let answer = try await session.respond(to: """
            Locate the missing photo if present. Compare the two simulated fee policies without pricing repairs.
            \(dossier)
            """, options: .init(maximumResponseTokens: 450))
        return "\(rounds) surveys · \(window) token window\n\(answer.content)"
    }
}
