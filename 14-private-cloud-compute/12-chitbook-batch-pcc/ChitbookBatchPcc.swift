import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let counts = [3, -2, 5, -3, 1, -4, 2]
        let week = counts.enumerated().map { index, amount in
            "Day \(index + 1) · \(amount) baths"
        }.joined(separator: "\n")
        let session = LanguageModelSession(model: try ModelCheck.cloud())
        let answer = try await session.respond {
            "Which shifts need a handoff note? Explain the pattern without computing a total."
            week
        }
        return "Book balance · \(counts.reduce(0, +)) baths\n\(answer.content)"
    }
}
