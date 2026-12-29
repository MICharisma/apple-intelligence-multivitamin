import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct GradeProposal {
    @Guide(.anyOf(["witness", "merit", "distinction"])) var grade: String
    @Guide(description: "A short, factual reason for a human reviewer.") var rationale: String
}

enum F11E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let stream = session.streamResponse(to: "Propose a grade for review. \(Evidence.silt.record)", generating: GradeProposal.self)
        var display = "Awaiting a recommendation"
        for try await snapshot in stream {
            // region: partiallygenerated-1
            // focus: SealGrade(rawValue: value)
            guard let value = snapshot.content.grade, let grade = SealGrade(rawValue: value) else { continue }
            display = "Proposed \(grade.rawValue)\n\(snapshot.content.rationale ?? "Reviewing evidence…")"
            // endregion: partiallygenerated-1
            // region: streamresponse-2
            // focus: input.progress(display)
            input.progress(display)
            // endregion: streamresponse-2
        }
        return display
    }
}
