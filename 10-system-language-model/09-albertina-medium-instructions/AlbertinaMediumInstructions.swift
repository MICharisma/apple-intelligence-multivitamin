import Foundation
import FoundationModels
import MultivitaminSupport

private func critiqueInstructions(for work: Work) -> Instructions {
    let axes = work.medium.criteria.joined(separator: ", ")
    return Instructions("Ask one question about this \(work.medium.rawValue) using one of these criteria: \(axes).")
}

enum F10E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let work = Work.all.first(where: { $0.id == input.text }) else { throw DeskError("Try ALB-441 or MAP-7.") }
        let session = LanguageModelSession(model: try ModelCheck.local(),
                                           instructions: critiqueInstructions(for: work))
        return try await session.respond(to: work.observation).content
    }
}
