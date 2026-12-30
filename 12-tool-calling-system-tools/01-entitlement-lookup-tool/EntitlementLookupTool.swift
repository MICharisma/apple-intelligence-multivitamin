import Foundation
import FoundationModels
import MultivitaminSupport

struct EntitlementLookup: Tool {
    var description: String { "Check which District Six benefit this guest can open right now." }

    @Generable struct Arguments {
        @Guide(.anyOf(["membership", "setlist"])) var benefit: String
    }

    func call(arguments: Arguments) async throws -> String {
        let offer: Offering = arguments.benefit == "setlist" ? .setlist : .member
        await VenueDesk.shared.refresh()
        let active = await VenueDesk.shared.entitlements.contains(offer.id)
        return "\(offer.title) · \(active ? "active" : "locked")"
    }
}

enum F12E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await VenueDesk.shared.load()
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [EntitlementLookup()])
        let result = try await session.respond(to: "Use the lookup. Can I open the setlist at District Six?")
        return "\(ModelCheck.trace(session))\n\(result.content)"
    }
}
