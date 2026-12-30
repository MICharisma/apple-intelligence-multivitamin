import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ChooseKotoLesson: AppIntent {
    static let title: LocalizedStringResource = "Choose a koto lesson product"
    static let supportedModes: IntentModes = .foreground
    static let description = IntentDescription("Choose the monthly school tier or a single advanced pack in the local store.")
    @Parameter(title: "Monthly lessons", description: "False for the permanent fingering pack.") var monthly: Bool

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let item: Offering = monthly ? .lessons : .koto
        let desk = VenueDesk.shared
        let price = try await desk.product(for: item).displayPrice
        await desk.refresh()
        if desk.entitlements.contains(item.id) { return .result(value: "Already in the wallet.") }
        // region: billing-term
        // focus: monthly ? "every month" : "once"
        let term = monthly ? "every month" : "once"
        try await requestConfirmation(actionName: .buy, dialog: "Confirm \(item.title) for \(price) \(term)?")
        // endregion: billing-term
        return .result(value: try await desk.purchase(item))
    }
}

enum F08E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: kyoto-lesson-tier",
            // region: skill-md-1
            // focus: a recurring lesson tier
            "description: Distinguish advanced koto fingering material from a recurring lesson tier or a thank-you tip.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: CheckKotoAccess
            "For advanced fingering, start with CheckKotoAccess. If access is present, tell the pupil they can open the pack. A tip cannot unlock an exercise.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: one-time pack
            "If the pupil says advanced pieces, ask whether they want the one-time pack or ongoing lessons. Use ChooseKotoLesson only for the option the pupil names. Read the duration and price before confirming.",
            // endregion: skill-guidance-3
            "A declined purchase ends the request. Do not switch the pupil to the other product.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
