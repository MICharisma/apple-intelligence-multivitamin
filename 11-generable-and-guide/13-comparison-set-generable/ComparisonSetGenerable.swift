import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct GalleryRanking {
    @Generable struct Placement {
        @Guide(.anyOf(["WEL-8", "WEL-9", "WEL-10"])) var work: String
        @Guide(.range(1...3)) var rank: Int
        var reason: String
    }
    @Guide(.count(3)) var results: [Placement]

    var complete: Bool {
        Set(results.map(\.rank)) == [1, 2, 3] &&
        Set(results.map(\.work)) == ["WEL-8", "WEL-9", "WEL-10"]
    }
}

enum F11E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let prompt = "Rank for accessibility. WEL-8 gallery ramp. WEL-9 tidal shade. WEL-10 wind ribbons. Give each a unique rank."
        let session = LanguageModelSession(model: try ModelCheck.local())
        let list = try await session.respond(to: prompt, generating: GalleryRanking.self).content
        guard list.complete else { return "Two placements conflict. Keep the three briefs unranked." }
        return list.results.sorted { $0.rank < $1.rank }
            .map { "\($0.rank). \($0.work) · \($0.reason)" }.joined(separator: "\n")
    }
}
