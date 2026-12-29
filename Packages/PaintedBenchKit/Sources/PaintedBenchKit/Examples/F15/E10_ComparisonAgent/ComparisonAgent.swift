import Foundation
import FoundationModels
import MultivitaminSupport

struct BriefWindow: LanguageModelSession.DynamicProfile {
    var body: some DynamicProfile {
        Profile { Instructions("Compare the current gallery proposal with the previous one. Name one visual difference.") }
            // region: historytransform-1
            // focus: history.suffix(2)
            .historyTransform { history in Array(history.suffix(2)) }
            // endregion: historytransform-1
            .maximumResponseTokens(120)
    }
}

enum F15E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try ModelCheck.local()
        let session = LanguageModelSession(profile: BriefWindow())
        let briefs = ["A steep entrance under a skylight.", Work.gallery.observation, "A level court with a shaded west wall."]
        var notes: [String] = []
        // region: languagemodelsession-2
        // focus: for (index, brief)
        for (index, brief) in briefs.enumerated() {
            let reply = try await session.respond(to: "Proposal \(index + 1) · \(brief)")
            notes.append("\(index + 1) · \(reply.content)")
        }
        // endregion: languagemodelsession-2
        return notes.joined(separator: "\n\n")
    }
}
