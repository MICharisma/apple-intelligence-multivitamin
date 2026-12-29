import Foundation
import FoundationModels
import MultivitaminSupport
import StoreKit

struct CounterCheck: Tool {
    let description = "Read the selected local tip price and whether the separate Christmas pack is unlocked."
    @Generable struct Arguments { @Guide(.anyOf(["1", "3", "5"])) var euros: String }

    func call(arguments: Arguments) async throws -> String {
        let offer = try Offering.tip(euros: Decimal(Int(arguments.euros) ?? 0))
        let price = try await VenueDesk.shared.product(for: offer).displayPrice
        await VenueDesk.shared.refresh()
        let ownsPack = await VenueDesk.shared.entitlements.contains(Offering.christmas.id)
        return "\(price) · Christmas pack \(ownsPack ? "owned" : "locked")"
    }
}

struct CounterProfile: LanguageModelSession.DynamicProfile {
    // region: sessionstate-1
    // focus: var checked
    @SessionState var checked = false
    // endregion: sessionstate-1
    var body: some DynamicProfile {
        Profile {
            Instructions("Prepare an optional thank-you. Check the price and Christmas pack separately. No purchase.")
            if !checked { CounterCheck() }
        }
        // region: ontooloutput-2
        // focus: checked = true
        .onToolOutput { checked = true }
        // endregion: ontooloutput-2
        .maximumResponseTokens(160)
    }
}

enum F15E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await VenueDesk.shared.load()
        _ = try ModelCheck.local()
        let session = LanguageModelSession(profile: CounterProfile())
        let note = try await session.respond(to: "Draft a thank-you for a 3 euro tip. Use CounterCheck once and tell me about the pack.")
        return "\(ModelCheck.trace(session))\nDraft only · \(note.content)"
    }
}
