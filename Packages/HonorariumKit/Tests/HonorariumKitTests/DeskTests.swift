import Foundation
import MultivitaminSupport
import Testing
@testable import HonorariumKit

@Test func tipsAreSeparateConsumables() throws {
    let prices = try [1, 3, 5].map { try Offering.tip(euros: Decimal($0)).id }
    #expect(prices == ["lisbon.belem.tip.jar.1", "lisbon.belem.tip.jar.3", "lisbon.belem.tip.jar.5"])
    #expect(throws: DeskError.self) { try Offering.tip(euros: 4) }
    #expect(Set(Offering.catalog.map(\.id)).count == Offering.catalog.count)
    #expect(Offering.christmas.kind == .packs)
    #expect(Offering.family.kind == .memberships)
}
