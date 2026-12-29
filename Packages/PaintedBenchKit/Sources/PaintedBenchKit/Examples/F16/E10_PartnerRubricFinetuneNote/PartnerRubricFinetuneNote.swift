import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct DesignVerdict {
    @Guide(.range(0...100)) var repair: Int
    var observation: String
}

// region: languagemodel-1
// focus: critic: some LanguageModel
func designVerdict(critic: some LanguageModel) async throws -> DesignVerdict {
// endregion: languagemodel-1
    let session = LanguageModelSession(model: critic)
    // region: generating-2
    // focus: DesignVerdict.self
    return try await session.respond(to: Work.hinge.observation, generating: DesignVerdict.self).content
    // endregion: generating-2
}

enum F16E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let fixture = DesignVerdict(repair: 91, observation: "The two thumb screws are reachable during a scene change.")
        let verdict = try await designVerdict(critic: ReplayModel(value: fixture))
        return "Recorded partner verdict · \(verdict.repair)/100\n\(verdict.observation)"
    }
}
