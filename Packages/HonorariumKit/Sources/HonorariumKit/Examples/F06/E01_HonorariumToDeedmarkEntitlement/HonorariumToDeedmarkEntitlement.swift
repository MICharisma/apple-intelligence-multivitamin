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
        // region: storekit-1
        // focus: desk.entitlements.contains
        guard desk.entitlements.contains(Offering.mold.id) else {
            throw DeskError("Unlock the local mold set in Honorarium before requesting a seal.")
        }
        // endregion: storekit-1
        return DeskHandoff(.entitlement, reference: Offering.mold.id, from: .honorarium, to: .deedmark,
                           fields: ["venue": Offering.mold.venue, "purpose": "Kiln favor review"])
    }

    func perform() async throws -> some IntentResult & ReturnsValue<IntentFile> {
        let record = try await Self.receipt()
        // region: intentfile-2
        // focus: type: .json
        let file = IntentFile(data: try record.data(), filename: "kiln-right.json", type: .json)
        return .result(value: file)
        // endregion: intentfile-2
    }
}

enum F06E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await ExportKilnRight.receipt().jsonText()
    }
}
