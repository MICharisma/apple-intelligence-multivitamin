import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct PrintMarks {
    @Guide(.range(0...10)) var line: Int
    @Guide(.range(0...10)) var burr: Int
    @Guide(.range(0...10)) var tone: Int
    @Guide(description: "One observed print detail explaining these marks.") var observation: String
}

enum F11E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let marks = try await session.respond(to: Work.plate.observation, generating: PrintMarks.self).content
        let scaled = [marks.line, marks.burr, marks.tone].map { $0 * 10 }
        let card = try ScoreCard(.plate, marks: scaled, reason: marks.observation)
        return "Draft only\n\(card.summary)"
    }
}
