import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
struct RestoreStatus: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Wallet check")
    @Property(title: "Active seats") var seats: Int
    @Property(title: "Restore source", visibility: .internal) var source: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(seats) active seats") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReconcileSeats: AppIntent {
    static let title: LocalizedStringResource = "Refresh local membership seats"
    static let description = IntentDescription("Refresh verified entitlements only. Never purchase a replacement.")
    static let isDiscoverable = false

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<RestoreStatus> {
        let desk = VenueDesk.shared
        await desk.refresh()
        let result = RestoreStatus()
        result.source = "Local StoreKit"
        result.seats = Offering.catalog.filter {
            $0.kind == .memberships && desk.entitlements.contains($0.id)
        }.count
        return .result(value: result)
    }
}

enum F07E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let status = try await ReconcileSeats().perform().value
        return "\(status?.seats ?? 0) local memberships. Extra-hour tips are consumable."
    }
}
