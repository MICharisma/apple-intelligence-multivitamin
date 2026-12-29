import Foundation
import StoreKit
import StoreKitTest
import Testing
import MultivitaminSupport
@testable import HonorariumKit

private final class StoreResources {}

/// The test target owns a separate local transaction history and never opens the App Store.
@Test @MainActor func localCounter() async throws {
    let url = try #require(Bundle(for: StoreResources.self).url(forResource: "Honorarium", withExtension: "storekit"))
    let store = try SKTestSession(contentsOf: url)
    store.resetToDefaultState()
    store.clearTransactions()
    store.disableDialogs = true
    defer {
        store.clearTransactions()
        store.resetToDefaultState()
    }
    #expect(store.storefront == "PRT")
    let desk = VenueDesk.shared
    try await desk.load()
    try #require(Set(desk.products.keys) == Set(Offering.catalog.map(\.id)))
    let tip = try Offering.tip(euros: 3)
    let product = try #require(desk.products[tip.id])
    #expect(product.price == 3)
    #expect(product.priceFormatStyle.currencyCode == "EUR")
    #expect(product.type == .consumable)
    _ = try await desk.purchase(tip)
    #expect(desk.tips.map(\.offering) == [tip])
    #expect(desk.entitlements.isEmpty)
    await #expect(throws: DeskError.self) { try await ExportKilnRight.receipt() }

    _ = try await desk.purchase(.mold)
    let molds = try #require(store.allTransactions().first { $0.productIdentifier == Offering.mold.id })
    try await expectAccess(.mold, active: true)
    let proof = try await ExportKilnRight.receipt()
    #expect(proof.reference == Offering.mold.id)
    try store.refundTransaction(identifier: UInt(molds.identifier))
    try await expectAccess(.mold, active: false)
    await #expect(throws: DeskError.self) { try await ExportKilnRight.receipt() }

    if #available(iOS 27.3, macOS 27.3, *) {
        _ = try await store.buyProduct(identifier: Offering.koto.id)
        try await expectAccess(.koto, active: true)
        #expect(try await F07E02.run(LessonInput("")) == "Advanced fingering available.")
        _ = try await store.buyProduct(identifier: Offering.member.id)
        try await expectAccess(.member, active: true)
        let current = try await ReconcileSeats().perform()
        #expect(current.value?.seats == 1)
        try store.expireSubscription(productIdentifier: Offering.member.id)
        try await expectAccess(.member, active: false)
        let expired = try await ReconcileSeats().perform()
        #expect(expired.value?.seats == 0)
    }
}

// StoreKit posts updates asynchronously after the session accepts a change.
@MainActor private func expectAccess(_ item: Offering, active: Bool) async throws {
    let deadline = ContinuousClock.now + .seconds(5)
    let desk = VenueDesk.shared
    repeat {
        await desk.refresh()
        if desk.entitlements.contains(item.id) == active { return }
        try await Task.sleep(for: .milliseconds(60))
    } while ContinuousClock.now < deadline
    try #require(desk.entitlements.contains(item.id) == active, "Check \(item.id) in the local wallet")
}
