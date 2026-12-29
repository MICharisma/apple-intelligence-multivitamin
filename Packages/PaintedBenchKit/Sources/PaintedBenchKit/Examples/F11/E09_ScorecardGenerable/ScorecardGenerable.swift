import Foundation
import FoundationModels
import MultivitaminSupport

// region: generable-1
// focus: @Generable
@Generable
// endregion: generable-1
struct PrintMarks {
    // region: guide-2
    // focus: .range(0...10)
    @Guide(.range(0...10)) var line: Int
    @Guide(.range(0...10)) var burr: Int
    @Guide(.range(0...10)) var tone: Int
    // endregion: guide-2
    @Guide(description: "One observed print detail explaining these marks.") var observation: String
}

enum F11E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let marks = try await session.respond(to: Work.plate.observation, generating: PrintMarks.self).content
        // region: generable-3
        // focus: map { $0 * 10 }
        let scaled = [marks.line, marks.burr, marks.tone].map { $0 * 10 }
        let card = try ScoreCard(.plate, marks: scaled, reason: marks.observation)
        // endregion: generable-3
        return "Draft only\n\(card.summary)"
    }
}
