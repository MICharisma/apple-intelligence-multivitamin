import AppIntents
import Foundation
import MultivitaminSupport
import StoreKit

struct RestoreFamilySeats: AppIntent {
    static let title: LocalizedStringResource = "Restore Lyon family seats"
    static let supportedModes: IntentModes = .foreground
    @Parameter(title: "Family contact", default: "Camille") var member: String

    func message(active: Bool) -> IntentDialog {
        active ? "\(member), your family seats are in the wallet."
               : "\(member), no current family seat was found."
    }

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog {
        let desk = VenueDesk.shared
        try await desk.load()
        try await AppStore.sync()
        await desk.refresh()
        return .result(dialog: message(active: desk.entitlements.contains(Offering.family.id)))
    }
}

enum F02E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let restoring = RestoreFamilySeats()
        restoring.member = input.text
        let active = VenueDesk.shared.entitlements.contains(Offering.family.id)
        return "\(restoring.member) · Lyon family seat \(active ? "active" : "absent from the wallet")"
    }
}
