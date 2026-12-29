import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PosterComparisonSet {
    @Generable enum Panel: String, Hashable { case left, center, right }
    // region: guide-1
    // focus: .count(3)
    @Guide(.count(3)) var byContrast: [Panel]
    // endregion: guide-1
    var explanation: String
}

enum F13E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let photos = try (0..<3).map { try input.photo($0) }
        let comparison = try await session.respond(generating: PosterComparisonSet.self) {
            // region: attachment-label-2
            // focus: .label("center")
            Attachment(photos[0]).label("left")
            Attachment(photos[1]).label("center")
            Attachment(photos[2]).label("right")
            // endregion: attachment-label-2
            "Rank left, center and right from strongest to weakest contrast. Use each name once. Give a visual reason."
        }.content
        // region: generable-3
        // focus: Set(comparison.byContrast).count
        guard Set(comparison.byContrast).count == 3 else { return "A poster was repeated. Compare the three by hand." }
        // endregion: generable-3
        return comparison.byContrast.map(\.rawValue).joined(separator: " → ") + "\n" + comparison.explanation
    }
}
