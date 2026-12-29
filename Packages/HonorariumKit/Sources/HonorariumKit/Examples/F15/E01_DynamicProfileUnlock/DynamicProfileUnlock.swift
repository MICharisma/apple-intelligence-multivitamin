import Foundation
import FoundationModels
import MultivitaminSupport

extension SessionPropertyValues {
    // region: sessionpropertyentry-1
    // focus: var longGuide
    @SessionPropertyEntry var longGuide = false
    // endregion: sessionpropertyentry-1
}

struct KotoGuide: LanguageModelSession.DynamicProfile {
    @SessionProperty(\.longGuide) var long
    let local: SystemLanguageModel
    let cloud: PrivateCloudComputeLanguageModel

    var body: some DynamicProfile {
        // region: dynamicprofile-2
        // focus: if long
        if long {
            Profile { Instructions("Develop the selected lesson into a short essay for a student.") }
                .model(cloud).reasoningLevel(.moderate)
        } else {
            Profile { Instructions("Pick just one koto fingering exercise. Return its name.") }
                .model(local).maximumResponseTokens(48)
        }
        // endregion: dynamicprofile-2
    }
}

enum F15E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(profile: KotoGuide(local: try ModelCheck.local(), cloud: try ModelCheck.cloud()))
        let topic = try await session.respond(to: "Choose a crossing exercise for advanced students.")
        input.progress(topic.content)
        // region: sessionproperty-3
        // focus: session.properties.longGuide = true
        session.properties.longGuide = true
        // endregion: sessionproperty-3
        return try await session.respond(to: "Explain why it belongs in the advanced pack.").content
    }
}
