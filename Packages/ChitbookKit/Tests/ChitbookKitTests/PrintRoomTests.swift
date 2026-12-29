import FoundationModels
import Testing
@testable import ChitbookKit

@MainActor @Test func lostConnectionUsesLocalCopyOnce() async throws {
    var requests = 0
    for available in [false, true] {
        let text = try await printRoomCopy(available: available) {
            requests += 1
            throw PrivateCloudComputeLanguageModel.Error.networkFailure(.init(debugDescription: "Offline"))
        } local: { "Two hours" }
        #expect(text == "Two hours")
        #expect(requests == (available ? 1 : 0))
    }
    let connected = try await printRoomCopy(available: true, remote: { "Remote" }, local: { "Local" })
    #expect(connected == "Remote")
}

@MainActor @Test func approvedBoardMatchCannotBeReplayed() async throws {
    let ledger = Ledger()
    try ledger.post(4, at: .spruce, note: "delivery")
    try ledger.post(-4, at: .spruce, note: "return")
    let slips = ledger.open(at: .spruce)
    let tool = MatchBoards(ledger: ledger, pair: (slips[0].id, slips[1].id))
    _ = try await tool.call(arguments: .init(credit: "unrelated", debt: "return"))
    #expect(ledger.open(at: .spruce).count == 2)
    let proposal = MatchBoards.Arguments(credit: "delivery", debt: "return")
    _ = try await tool.call(arguments: proposal)
    #expect(ledger.open(at: .spruce).isEmpty)
    await #expect(throws: Error.self) { try await tool.call(arguments: proposal) }
}
