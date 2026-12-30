import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct TipReceipt {
    @Guide(description: "Whole euros copied from the slip", .range(1...5))
    var euros: Int
    @Guide(description: "One short thank-you to the early shift") var message: String
}

enum F11E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let tier = try input.positiveAmount(limit: 5)
        _ = try Offering.tip(euros: Decimal(tier))
        let session = LanguageModelSession(model: try ModelCheck.local())
        let slip = try await session.respond(to: "A guest tipped \(tier) euros in Belém.", generating: TipReceipt.self).content
        guard slip.euros == tier else { return "Discarded a draft with the wrong amount." }
        return "Draft · €\(tier)\n\(slip.message)"
    }
}
