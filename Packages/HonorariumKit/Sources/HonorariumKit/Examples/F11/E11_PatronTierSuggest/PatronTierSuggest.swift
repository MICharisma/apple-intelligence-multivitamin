import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct SeatSuggestion {
    // region: guide-1
    // focus: .anyOf(["family", "individual", "clarify"])
    @Guide(description: "Family for a shared household, individual for one pupil, clarify if unstated.",
           .anyOf(["family", "individual", "clarify"]))
    // endregion: guide-1
    var kind: String
    @Guide(description: "One sentence explaining the choice without offering a price.") var reason: String
}

enum F11E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        // region: generating-2
        // focus: SeatSuggestion.self
        let suggestion = try await session.respond(to: input.text, generating: SeatSuggestion.self).content
        // endregion: generating-2
        if suggestion.kind == "clarify" { return "Is the seat for one person or a household?" }
        return "\(suggestion.kind.capitalized) · \(suggestion.reason)\nCheck current access before choosing a product."
    }
}
