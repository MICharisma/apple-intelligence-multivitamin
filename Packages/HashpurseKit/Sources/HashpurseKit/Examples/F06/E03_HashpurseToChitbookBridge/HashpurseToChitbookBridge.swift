import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct PendingChit: Codable {
    let funding: ChainID
    let amount: Int64
    let destination: ChainID
    // region: codable-1
    // focus: funding.unit
    var fields: [String: String] {
        ["funding": funding.rawValue, "amount": String(amount), "unit": funding.unit,
    // endregion: codable-1
         "waitingFor": destination.rawValue, "state": "unsettled"]
    }
}

enum F06E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let invoice = Bounty.ferry.legs[0]
        // region: transferable-2
        // focus: destination: invoice.chain
        let mark = PendingChit(funding: .base, amount: 3, destination: invoice.chain)
        // endregion: transferable-2
        return try DeskHandoff(.remainder, reference: Bounty.ferry.id, from: .hashpurse, to: .chitbook,
                               fields: mark.fields).jsonText()
    }
}
