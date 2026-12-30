import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct SeatSuggestion {
    @Guide(description: "Family for a shared household, individual for one pupil, clarify if unstated.",
           .anyOf(["family", "individual", "clarify"]))
    var kind: String
    @Guide(description: "One sentence explaining the choice without offering a price.") var reason: String
}

enum F11E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let suggestion = try await session.respond(to: input.text, generating: SeatSuggestion.self).content
        if suggestion.kind == "clarify" { return "Is the seat for one person or a household?" }
        return "\(suggestion.kind.capitalized) · \(suggestion.reason)\nCheck current access before choosing a product."
    }
}
