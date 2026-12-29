import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct DraftSplit {
    // region: generable-1
    // focus: enum Rail
    @Generable enum Rail: String { case solana, lightning, base }
    // endregion: generable-1

    @Generable struct Destination {
        var rail: Rail
        @Guide(description: "The exact simulated nickname", .anyOf(["cleaner", "letterer", "inker"]))
        var nickname: String
    }
    // region: guide-2
    // focus: .count(2...6)
    @Guide(.count(2...6)) var legs: [Destination]
    // endregion: guide-2
}

enum F11E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.mapo
        let source = plan.legs.map { "\($0.address.nickname):\($0.chain.rawValue)" }
        let session = LanguageModelSession(model: try ModelCheck.local())
        let draft = try await session.respond(to: "Copy these three simulation routes exactly: \(source.joined(separator: ", ")).",
                                              generating: DraftSplit.self).content
        let routes = draft.legs.map { "\($0.nickname):\($0.rail.rawValue)" }
        // region: generable-3
        // focus: routes.sorted() == source.sorted()
        guard routes.sorted() == source.sorted() else { return "Route mismatch. Keep the original.\n\(plan.confirmation)" }
        // endregion: generable-3
        return routes.joined(separator: "\n")
    }
}
