import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct FamilySeatStatus: AppIntent {
    static let title: LocalizedStringResource = "Check the Lyon family seat"
    static let description = IntentDescription("Report current family access with no purchase or restore prompt.")
    // region: family-lookup
    // focus: ReturnsValue<Bool>
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Bool> {
        await VenueDesk.shared.refresh()
        return .result(value: VenueDesk.shared.entitlements.contains(Offering.family.id))
    // endregion: family-lookup
    }
}

enum F08E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: family-seat-onboarding",
            // region: skill-md-1
            // focus: recover its shared marionette seats
            "description: Help a Lyon family recover its shared marionette seats without buying a second subscription.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: FamilySeatStatus
            "Use FamilySeatStatus first. If the seat is current, explain how to find it in the patron wallet. Stop there, even if someone has changed phones.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: never permission to purchase
            "If access is missing, ask the family organizer whether to run Restore Lyon family seats in Shortcuts. Wait for the wallet to refresh and check again. A delay or cancellation is never permission to purchase.",
            // endregion: skill-guidance-3
            "If the seat still does not appear, suggest checking the local StoreKit family configuration with the organizer. Do not offer a tip as a remedy.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
