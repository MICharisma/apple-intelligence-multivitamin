import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

struct ExportKilnRight: AppIntent {
    static let title: LocalizedStringResource = "Export a local mold entitlement"

    @MainActor static func receipt() async throws -> DeskHandoff {
        let desk = VenueDesk.shared
        await desk.refresh()
        guard desk.entitlements.contains(Offering.mold.id) else {
            throw DeskError("Unlock the local mold set in Honorarium before requesting a seal.")
        }
        return DeskHandoff(.entitlement, reference: Offering.mold.id, from: .honorarium, to: .deedmark,
                           fields: ["venue": Offering.mold.venue, "purpose": "Kiln favor review"])
    }

    func perform() async throws -> some IntentResult & ReturnsValue<IntentFile> {
        let record = try await Self.receipt()
        let file = IntentFile(data: try record.data(), filename: "kiln-right.json", type: .json)
        return .result(value: file)
    }
}

enum F06E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await ExportKilnRight.receipt().jsonText()
    }
}
