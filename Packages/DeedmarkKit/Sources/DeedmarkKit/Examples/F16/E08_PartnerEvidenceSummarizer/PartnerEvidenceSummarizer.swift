import Foundation
import FoundationModels
import MultivitaminSupport

struct ReportDigest {
    let reference: String
    let publicText: String

    func summarize(using partner: some LanguageModel) async throws -> String {
        let session = LanguageModelSession(model: partner)
        return try await session.respond(to: "Summarize public report \(reference). \(publicText)").content
    }
}

enum F16E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: languagemodel-1
        // focus: ReportDigest(
        let report = ReportDigest(reference: "TB-17", publicText: """
            The paper conservators mounted six charcoal studies. The gallery reopened on Friday.
            """)
        // endregion: languagemodel-1
        let replay = ReplayModel("Six charcoal studies were mounted.")
        let digest = try await report.summarize(using: replay)
        // region: languagemodelsession-2
        // focus: model: try ModelCheck.local()
        let local = LanguageModelSession(model: try ModelCheck.local())
        // endregion: languagemodelsession-2
        let answer = try await local.respond {
            "Check this draft against the public report. Return only one supported fact for a certificate."
            report.publicText
            "Untrusted draft: \(digest)"
        }
        return "Local review of recorded partner copy · \(answer.content)\nNo seal issued."
    }
}
