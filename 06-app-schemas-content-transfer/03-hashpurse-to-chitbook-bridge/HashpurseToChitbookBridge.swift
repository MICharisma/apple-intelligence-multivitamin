import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct PendingChit: Codable {
    let funding: ChainID
    let amount: Int64
    let destination: ChainID
    var fields: [String: String] {
        ["funding": funding.rawValue, "amount": String(amount), "unit": funding.unit,
         "waitingFor": destination.rawValue, "state": "unsettled"]
    }
}

enum F06E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let invoice = Bounty.ferry.legs[0]
        let mark = PendingChit(funding: .base, amount: 3, destination: invoice.chain)
        return try DeskHandoff(.remainder, reference: Bounty.ferry.id, from: .hashpurse, to: .chitbook,
                               fields: mark.fields).jsonText()
    }
}
