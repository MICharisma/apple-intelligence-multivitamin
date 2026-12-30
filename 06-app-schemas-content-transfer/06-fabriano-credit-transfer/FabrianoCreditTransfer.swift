import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct SheetTransfer: Codable {
    let sheets: Int
    let sending: String
    let receiving: String

    func prepare() throws -> DeskHandoff {
        guard sending != receiving, sheets > 0 else { throw DeskError("Choose a different rack and positive sheets.") }
        return DeskHandoff(.credit, reference: "mill-racks", from: .chitbook, to: .chitbook,
                           fields: ["from": sending, "to": receiving, "sheets": String(sheets)])
    }
}

enum F06E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let shift = SheetTransfer(sheets: try input.positiveAmount(limit: 500), sending: "Damp pack", receiving: "Dry loft")
        let received = try JSONDecoder().decode(SheetTransfer.self, from: JSONEncoder().encode(shift))
        return try received.prepare().jsonText()
    }
}
