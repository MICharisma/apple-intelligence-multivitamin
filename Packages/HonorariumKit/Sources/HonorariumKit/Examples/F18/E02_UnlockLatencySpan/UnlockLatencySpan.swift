import Foundation
import FoundationModels
import MultivitaminSupport
import OSLog

enum F18E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let signposts = OSSignposter(subsystem: "studio.micharisma.Honorarium", category: "Lessons")
        // region: ossignposter-1
        // focus: beginInterval
        let span = signposts.beginInterval("Koto blurb")
        defer { signposts.endInterval("Koto blurb", span) }
        // endregion: ossignposter-1
        // region: continuousclock-2
        // focus: ContinuousClock.now
        let start = ContinuousClock.now
        // endregion: continuousclock-2
        do {
            let answer = try await session.respond(to: "Give a koto music lesson on alternating strings a one-line shelf label.",
                                                   contextOptions: .init())
            let elapsed = start.duration(to: .now)
            return "\(elapsed.formatted(.units(allowed: [.seconds, .milliseconds]))) · \(answer.usage.output.totalTokenCount) tokens\n\(answer.content)"
        } catch LanguageModelError.guardrailViolation, LanguageModelError.refusal {
            return "Request declined after \(start.duration(to: .now)). Keep the existing label."
        }
    }
}
