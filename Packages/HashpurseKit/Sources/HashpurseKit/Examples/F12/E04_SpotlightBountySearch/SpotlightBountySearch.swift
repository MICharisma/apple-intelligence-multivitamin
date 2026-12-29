import CoreSpotlight
import Foundation
import FoundationModels
import MultivitaminSupport

enum F12E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: corespotlightsource-1
        // focus: maximumResultCount
        var source = CoreSpotlightSource(fetchAttributes: [.title, .contentDescription])
        source.maximumResultCount = 5
        // endregion: corespotlightsource-1
        // region: spotlightsearchtool-2
        // focus: .coreSpotlight(source)
        let search = SpotlightSearchTool(configuration: .init(
            sources: [.coreSpotlight(source)], guide: .focused(.items), maximumResponseSize: 1_024
        ))
        // endregion: spotlightsearchtool-2
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [search])
        let question = "Search Spotlight for simulated bounties mentioning \(input.text). Name only actual search hits."
        let answer = try await session.respond(to: question)
        return "\(ModelCheck.trace(session))\n\(answer.content)"
    }
}
