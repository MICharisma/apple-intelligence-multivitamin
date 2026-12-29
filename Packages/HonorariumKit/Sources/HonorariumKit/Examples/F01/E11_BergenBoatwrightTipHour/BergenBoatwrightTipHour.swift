import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct TipLoftingHour: AppIntent {
    static let title: LocalizedStringResource = "Tip for one lofting hour"
    static let supportedModes: IntentModes = .foreground

    // region: parameter-1
    // focus: inclusiveRange: (1, 60)
    @Parameter(title: "Minutes at the loft", default: 60, inclusiveRange: (1, 60)) var minutes: Double
    // endregion: parameter-1

    func duration() throws -> Measurement<UnitDuration> {
        guard (1...60).contains(minutes) else { throw DeskError("Enter 1 to 60 minutes.") }
        // region: measurement-2
        // focus: Measurement(value: minutes, unit: .minutes)
        return Measurement(value: minutes, unit: .minutes)
        // endregion: measurement-2
    }

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let time = try duration()
        let price = try await VenueDesk.shared.product(for: .loft).displayPrice
        // region: requestconfirmation-3
        // focus: actionName: .buy
        try await requestConfirmation(actionName: .buy, dialog: "Tip \(price) for \(time.formatted()) at the loft?")
        // endregion: requestconfirmation-3
        let result = try await VenueDesk.shared.purchase(.loft)
        return .result(dialog: "\(result)")
    }
}

enum F01E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = TipLoftingHour()
        action.minutes = Double(input.text) ?? 0
        return "\(try action.duration().formatted()) · one \(Offering.loft.title) tip"
    }
}
