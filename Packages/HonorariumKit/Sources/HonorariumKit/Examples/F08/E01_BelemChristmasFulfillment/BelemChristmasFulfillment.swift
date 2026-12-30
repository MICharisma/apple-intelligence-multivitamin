import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct CheckSeasonalRight: AppIntent {
    static let title: LocalizedStringResource = "Check the Belém order pack"
    static let description = IntentDescription("Check local access to the Christmas pack without charging.")
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Bool> {
        await VenueDesk.shared.refresh()
        return .result(value: VenueDesk.shared.entitlements.contains(Offering.christmas.id))
    }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct UnlockChristmasOrders: AppIntent {
    static let title: LocalizedStringResource = "Unlock the Belém order pack"
    static let description = IntentDescription("Buy the seasonal order pack once in the local store.")
    static let supportedModes: IntentModes = .foreground
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let desk = VenueDesk.shared
        let price = try await desk.product(for: .christmas).displayPrice
        // region: owned-pack
        // focus: desk.entitlements.contains(Offering.christmas.id)
        await desk.refresh()
        if desk.entitlements.contains(Offering.christmas.id) { return .result(value: "Pack already owned.") }
        try await requestConfirmation(actionName: .buy, dialog: "Unlock the Christmas pack for \(price)?")
        // endregion: owned-pack
        return .result(value: try await desk.purchase(.christmas))
    }
}

enum F08E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: belem-christmas-fulfillment",
            // region: skill-md-1
            // focus: thank the Christmas shift
            "description: Help a Belém customer thank the Christmas shift and arrange access to the seasonal order pack.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: TipChristmasCrew
            "If the customer wants to thank the crew, use TipChristmasCrew. Ask which jar, one, three or five euros. Wait for the tip result. A tip never includes the pack.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: CheckSeasonalRight
            "For Christmas orders, use CheckSeasonalRight. If the pack is already owned, say so and stop. Otherwise ask whether the customer wants the separate pack. Only on a yes, call UnlockChristmasOrders and let the customer confirm the displayed price.",
            // endregion: skill-guidance-3
            // region: skill-guidance-4
            // focus: Never retry
            "After a purchase, check access again. Report pending or cancelled as such. Never retry a charge on your own.",
            // endregion: skill-guidance-4
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
