import Foundation
import FoundationModels
import MultivitaminSupport

// region: instructions-1
// focus: func critiqueInstructions(for work: Work)
private func critiqueInstructions(for work: Work) -> Instructions {
    let axes = work.medium.criteria.joined(separator: ", ")
    return Instructions("Ask one question about this \(work.medium.rawValue) using one of these criteria: \(axes).")
}
// endregion: instructions-1

enum F10E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let work = Work.all.first(where: { $0.id == input.text }) else { throw DeskError("Try ALB-441 or MAP-7.") }
        // region: languagemodelsession-2
        // focus: instructions: critiqueInstructions(for: work)
        let session = LanguageModelSession(model: try ModelCheck.local(),
                                           instructions: critiqueInstructions(for: work))
        // endregion: languagemodelsession-2
        return try await session.respond(to: work.observation).content
    }
}
