import Testing
@testable import HashpurseKit

@Test func ferryBalancesKeepExactNativeAmounts() {
    let tool = FerryBalances()
    let rows = tool.balances(includeReserve: true)
    #expect(rows.map(\.chain) == ["base", "lightning", "bitcoin"])
    #expect(rows.map(\.amount) == ["2000000000000000", "7500", "7500"])
    #expect(rows.map(\.unit) == ["wei", "sats", "sats"])
    #expect(tool.balances(includeReserve: false).count == 2)
    #expect(PanelAllowance.rows == ["cleaner · 12500000 lamports", "letterer · 15000 sats"])
}

@Test func dossierKeepsAnAuditGapAndBothFees() {
    let notes = bladeDossier(rounds: 640)
    #expect(notes.split(separator: "\n").count == 642)
    #expect(notes.contains("Survey 143 · blade 19 · sector 15 · seam south · missing photo"))
    #expect(notes.hasSuffix(ChainID.base.quote.summary + "\n" + ChainID.ethereum.quote.summary))
}
