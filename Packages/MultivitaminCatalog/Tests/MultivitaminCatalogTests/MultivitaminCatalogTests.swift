import Testing
@testable import MultivitaminCatalog

@Test func megaAppIDsMatchCatalogContract() {
    #expect(MegaAppID.all.map(\.rawValue) == [
        "honorarium",
        "hashpurse",
        "chitbook",
        "deedmark",
        "painted-bench",
    ])
    #expect(MultivitaminCatalogAnchor.theme == "compensation")
}
