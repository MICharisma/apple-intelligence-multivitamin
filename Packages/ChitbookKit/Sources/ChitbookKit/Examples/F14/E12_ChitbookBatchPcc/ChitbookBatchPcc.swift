import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let counts = [3, -2, 5, -3, 1, -4, 2]
        // region: prompt-1
        // focus: counts.enumerated()
        let week = counts.enumerated().map { index, amount in
            "Day \(index + 1) · \(amount) baths"
        }.joined(separator: "\n")
        // endregion: prompt-1
        let session = LanguageModelSession(model: try ModelCheck.cloud())
        // region: respond-to-2
        // focus: session.respond
        let answer = try await session.respond {
            "Which shifts need a handoff note? Explain the pattern without computing a total."
            week
        // endregion: respond-to-2
        }
        return "Book balance · \(counts.reduce(0, +)) baths\n\(answer.content)"
    }
}
