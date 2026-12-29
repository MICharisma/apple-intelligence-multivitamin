import Foundation
import FoundationModels
import MultivitaminSupport

struct FamilyGuard: Tool {
    let description = "Check whether a family pass is already active. Never purchase or renew."
    @Generable struct Arguments { @Guide(.anyOf(["Lyon"])) var venue: String }

    func call(arguments: Arguments) async throws -> String {
        await VenueDesk.shared.refresh()
        // region: tool-call-1
        // focus: entitlements.contains
        let active = await VenueDesk.shared.entitlements.contains(Offering.family.id)
        // endregion: tool-call-1
        return active ? "Active. Show the existing pass." : "Check the local family offer at the counter."
    }
}

enum F15E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await VenueDesk.shared.load()
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [FamilyGuard()],
                                           instructions: "Check the existing pass first. Never promise a seat, charge or renewal.")
        let note = try await session.respond(to: "Can my family come back to the Lyon puppet show? Call FamilyGuard once.")
        // region: tool-2
        // focus: guard !VenueDesk.shared.entitlements
        guard !VenueDesk.shared.entitlements.contains(Offering.family.id) else {
            return "Your family pass is active. Open the wallet."
        }
        // endregion: tool-2
        return "\(ModelCheck.trace(session))\nInformation only · \(note.content)"
    }
}
