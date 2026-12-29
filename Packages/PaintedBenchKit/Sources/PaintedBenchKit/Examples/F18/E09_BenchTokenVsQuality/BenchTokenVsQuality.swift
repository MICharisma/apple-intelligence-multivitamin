import Foundation
import FoundationModels
import MultivitaminSupport

enum F18E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let work = Work.plate
        let alternatives = [
            "Score line, burr and plate tone out of ten.",
            "Score line, burr and plate tone out of ten. Look at the right edge before the sky. Use the observed texture as evidence."
        ]
        let reference = [9, 8, 9]
        var results: [String] = []
        for wording in alternatives {
            let rubric = Instructions(wording)
            // region: tokencount-for-1
            // focus: model.tokenCount(for: rubric)
            let tokens = try await model.tokenCount(for: rubric)
            // endregion: tokencount-for-1
            let session = LanguageModelSession(model: model, instructions: rubric)
            let marks = try await session.respond(to: work.observation, generating: PrintMarks.self).content
            let observed = [marks.line, marks.burr, marks.tone]
            // region: generable-2
            // focus: zip(observed, reference)
            let error = zip(observed, reference).reduce(0) { $0 + abs($1.0 - $1.1) }
            // endregion: generable-2
            results.append("\(tokens) instruction tokens · \(observed) · total deviation \(error)")
        }
        return results.joined(separator: "\n")
    }
}
