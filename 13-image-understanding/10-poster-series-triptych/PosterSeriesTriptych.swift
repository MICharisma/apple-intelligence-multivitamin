import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PosterComparisonSet {
    @Generable enum Panel: String, Hashable { case left, center, right }
    @Guide(.count(3)) var byContrast: [Panel]
    var explanation: String
}

enum F13E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let photos = try (0..<3).map { try input.photo($0) }
        let comparison = try await session.respond(generating: PosterComparisonSet.self) {
            Attachment(photos[0]).label("left")
            Attachment(photos[1]).label("center")
            Attachment(photos[2]).label("right")
            "Rank left, center and right from strongest to weakest contrast. Use each name once. Give a visual reason."
        }.content
        guard Set(comparison.byContrast).count == 3 else { return "A poster was repeated. Compare the three by hand." }
        return comparison.byContrast.map(\.rawValue).joined(separator: " → ") + "\n" + comparison.explanation
    }
}
