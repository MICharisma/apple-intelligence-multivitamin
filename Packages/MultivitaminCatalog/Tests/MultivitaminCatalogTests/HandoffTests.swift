import Foundation
import Testing
@testable import MultivitaminCatalog

@Test func scoreRequiresEvidenceAndMatchingRecipient() throws {
    let card = DeskHandoff(.score, reference: "ALB-441", from: .paintedBench,
                           to: .deedmark, fields: ["score": "91"])
    let decoded = try JSONDecoder().decode(DeskHandoff.self, from: card.data())
    #expect(decoded == card)
    try decoded.validate(for: .deedmark)
    #expect(throws: HandoffError.self) { try decoded.validate(for: .hashpurse) }
    let draft = DeskHandoff(.score, reference: "ALB-441", from: .paintedBench,
                            to: .deedmark, fields: ["score": "84"])
    #expect(throws: HandoffError.self) { try draft.validate(for: .deedmark) }
}

@Test(arguments: DeskHandoff.Kind.allCases) func onlyNamedDesksCanExchange(_ kind: DeskHandoff.Kind) throws {
    let route = kind.route
    let record = DeskHandoff(kind, reference: "desk-7", from: route.from, to: route.to, fields: ["score": "85"])
    let file = try JSONDecoder().decode(DeskHandoff.self, from: Data(record.jsonText().utf8))
    try file.validate(for: route.to)
    for other in MegaAppID.all where other != route.from {
        let mislabeled = DeskHandoff(kind, reference: file.reference, from: other, to: route.to, fields: file.fields)
        #expect(throws: HandoffError.self) { try mislabeled.validate(for: route.to) }
    }
}
