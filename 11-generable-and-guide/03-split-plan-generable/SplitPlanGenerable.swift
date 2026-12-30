import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct DraftSplit {
    @Generable enum Rail: String { case solana, lightning, base }

    @Generable struct Destination {
        var rail: Rail
        @Guide(description: "The exact simulated nickname", .anyOf(["cleaner", "letterer", "inker"]))
        var nickname: String
    }
    @Guide(.count(2...6)) var legs: [Destination]
}

enum F11E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.mapo
        let source = plan.legs.map { "\($0.address.nickname):\($0.chain.rawValue)" }
        let session = LanguageModelSession(model: try ModelCheck.local())
        let draft = try await session.respond(to: "Copy these three simulation routes exactly: \(source.joined(separator: ", ")).",
                                              generating: DraftSplit.self).content
        let routes = draft.legs.map { "\($0.nickname):\($0.rail.rawValue)" }
        guard routes.sorted() == source.sorted() else { return "Route mismatch. Keep the original.\n\(plan.confirmation)" }
        return routes.joined(separator: "\n")
    }
}
