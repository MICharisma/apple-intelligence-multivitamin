import Foundation
import FoundationModels
import MultivitaminSupport

private func proofBook(_ work: Work, count: Int) -> String {
    let notes = ["Rich burr along lower edge", "Crosshatching holds", "Pale margin", "Dark shoulder"]
    return (1...count).map { i in
        let note = i == 4 ? work.observation : notes[(i - 1) % notes.count]
        return "Trial \(i) · pull \((i - 1) % 6 + 1) · \(note)"
    }.joined(separator: "\n")
}

enum F14E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let work = Work.plate
        let model = try ModelCheck.cloud()
        let size = try await model.contextSize
        let book = proofBook(work, count: min(480, max(4, (size - 3_000) / 36)))
        // region: instructions-1
        // focus: work.medium.criteria
        let rubric = Instructions("Evaluate only these axes: \(work.medium.criteria.joined(separator: ", ")).")
        // endregion: instructions-1
        let session = LanguageModelSession(model: model, instructions: rubric)
        // region: contextoptions-2
        // focus: reasoningLevel: .deep
        let answer = try await session.respond(to: "Compare trial 4 with its neighbors. Quote the trial numbers.\n\(book)",
                                              contextOptions: .init(reasoningLevel: .deep))
        return answer.content
        // endregion: contextoptions-2
    }
}
