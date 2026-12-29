import AppIntents
import CoreTransferable
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import SwiftUI

struct SettlementRow: Transferable {
    let desk: String
    let quantity: Int
    let unit: String
    // region: proxyrepresentation-1
    // focus: ProxyRepresentation
    static var transferRepresentation: some TransferRepresentation {
        ProxyRepresentation { item in "\(item.desk)\t\(item.quantity)\t\(item.unit)" }
    }
    // endregion: proxyrepresentation-1
}

@MainActor func settlementPaste() -> AnyView {
    let row = SettlementRow(desk: Workshop.still.name, quantity: 4, unit: Workshop.still.unit)
    // region: draggable-2
    // focus: .draggable(row)
    return AnyView(Label("Drag sample row · 4 cooks", systemImage: "tablecells").draggable(row))
    // endregion: draggable-2
}

enum F06E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let book = Ledger()
        let message = try book.settle("copper-1", against: "copper-2")
        return try DeskHandoff(.settlement, reference: "copper-1-2", from: .chitbook, to: .chitbook,
                               fields: ["desk": Workshop.still.name, "match": message, "cooks": "4"]).jsonText()
    }
}
