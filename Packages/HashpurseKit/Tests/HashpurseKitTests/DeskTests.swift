import Foundation
import MultivitaminSupport
import Testing
@testable import HashpurseKit

@MainActor @Test func confirmsTheFundingHoldAndEveryDestinationSeparately() throws {
    let purse = Purse()
    let plan = Bounty.blade
    #expect(plan.funding.chain == .base)
    #expect(plan.legs.map(\.chain) == [.ethereum, .solana, .solana])
    try purse.post(plan)
    #expect(throws: DeskError.self) { try purse.release(plan, by: "visitor") }
    #expect(purse.entries.isEmpty)
    try purse.release(plan, by: plan.releaser)
    #expect(throws: DeskError.self) { try purse.release(plan, by: plan.releaser) }
    #expect(purse.entries.count == 4)
    for _ in 1...10 { try purse.advance() }
    #expect(purse.rails[.base]?.entries.first?.state == .confirmed)
    #expect(purse.rails[.ethereum]?.entries.first?.state == .pending)
    for _ in 11...12 { try purse.advance() }
    #expect(purse.rails[.ethereum]?.entries.first?.state == .confirmed)
    #expect(!purse.isSettled(plan))
    for _ in 13...32 { try purse.advance() }
    #expect(purse.isSettled(plan))
}

@MainActor @Test(arguments: [false, true]) func ferryFallback(early: Bool) throws {
    let purse = Purse()
    try purse.post(.ferry)
    try purse.release(.ferry, by: "Aroha")
    let invoice = try #require(purse.rails[.lightning]?.entries.first)
    for _ in 1...39 { try purse.advance() }
    if early { try purse.reveal(invoice.id) }
    try purse.advance()
    #expect(throws: DeskError.self) { try purse.reveal(invoice.id) }
    #expect(purse.isSettled(.ferry) == early)
    for _ in 1...4 { try purse.advance() }
    #expect(purse.rails[.bitcoin]?.entries.count == (early ? 0 : 1))
    #expect(purse.isSettled(.ferry))
}

@Test func chainScopedFixtures() throws {
    var rail = SimulatedRail(chain: .ethereum)
    let row = Transfer(id: "demo", bounty: "demo", leg: Bounty.blade.funding, started: 0)
    #expect(throws: DeskError.self) { try rail.submit(row) }
    for plan in Bounty.all {
        #expect(plan.legs.allSatisfy { $0.address.id.contains(":sim-") && $0.units > 0 })
        #expect(Set(plan.legs.map(\.id)).count == plan.legs.count)
    }
}
