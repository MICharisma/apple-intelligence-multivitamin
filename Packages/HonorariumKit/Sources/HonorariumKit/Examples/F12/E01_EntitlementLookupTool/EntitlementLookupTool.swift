import Foundation
import FoundationModels
import MultivitaminSupport

// region: tool-1
// focus: EntitlementLookup: Tool
struct EntitlementLookup: Tool {
// endregion: tool-1
    var description: String { "Check which District Six benefit this guest can open right now." }

    @Generable struct Arguments {
        @Guide(.anyOf(["membership", "setlist"])) var benefit: String
    }

    func call(arguments: Arguments) async throws -> String {
        let offer: Offering = arguments.benefit == "setlist" ? .setlist : .member
        // region: tool-call-2
        // focus: await VenueDesk.shared.refresh()
        await VenueDesk.shared.refresh()
        // endregion: tool-call-2
        let active = await VenueDesk.shared.entitlements.contains(offer.id)
        return "\(offer.title) · \(active ? "active" : "locked")"
    }
}

enum F12E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await VenueDesk.shared.load()
        // region: languagemodelsession-3
        // focus: tools: [EntitlementLookup()]
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [EntitlementLookup()])
        // endregion: languagemodelsession-3
        let result = try await session.respond(to: "Use the lookup. Can I open the setlist at District Six?")
        return "\(ModelCheck.trace(session))\n\(result.content)"
    }
}
