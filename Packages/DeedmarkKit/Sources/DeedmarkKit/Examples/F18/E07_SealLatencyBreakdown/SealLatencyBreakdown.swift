import Foundation
import FoundationModels
import MultivitaminSupport
import Vision

enum F18E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let photo = try input.photo()
        let start = ContinuousClock.now
        // region: recognizetextrequest-1
        // focus: perform(on: photo)
        let observations = try await RecognizeTextRequest().perform(on: photo)
        // endregion: recognizetextrequest-1
        let words = observations.compactMap { $0.topCandidates(1).first?.string }.joined(separator: " ")
        let recognized = ContinuousClock.now
        guard !words.isEmpty else { return "No readable label. Generation skipped." }
        // region: languagemodelsession-2
        // focus: LanguageModelSession(model: model)
        let session = LanguageModelSession(model: model)
        // endregion: languagemodelsession-2
        let note = try await session.respond(to: "Copy this checklist heading exactly without adding any details: \(words)")
        let heading = note.content.localizedStandardContains(words) ? note.content : words
        let finished = ContinuousClock.now
        return "Vision · \(start.duration(to: recognized))\nDraft · \(recognized.duration(to: finished))\n\(heading)"
    }
}
