import AppIntents
import MultivitaminSupport
import StoreKit
import SwiftUI

struct Offering: Identifiable, Hashable, Sendable {
    enum Kind: String, CaseIterable, Sendable {
        case tips = "Tip jars", packs = "Unlock shop", memberships = "Membership"
    }

    let id: String
    let venue: String
    let title: String
    let kind: Kind

    static func tip(euros: Decimal) throws -> Self {
        guard let tier = [1, 3, 5].first(where: { Decimal($0) == euros }) else {
            throw DeskError("Choose €1, €3 or €5 at the Christmas counter.")
        }
        return Self(id: "lisbon.belem.tip.jar.\(tier)", venue: "Belém", title: "€\(tier) counter tip", kind: .tips)
    }

    static let christmas = Self(id: "lisbon.belem.christmas-pack.2026", venue: "Belém", title: "Christmas orders", kind: .packs)
    static let koto = Self(id: "kyoto.koto.fingering.advanced", venue: "Kyoto", title: "Advanced fingering", kind: .packs)
    static let kiln = Self(id: "oaxaca.clay.kiln.tip.2", venue: "Oaxaca", title: "Kiln tip", kind: .tips)
    static let mold = Self(id: "oaxaca.clay.mold.greda-set", venue: "Oaxaca", title: "Greda molds", kind: .packs)
    static let fiddle = Self(id: "tallinn.fiddle.extra-hour", venue: "Tallinn", title: "Extra fiddle hour", kind: .tips)
    static let loft = Self(id: "bergen.boatwright.lofting-hour", venue: "Bergen", title: "Lofting hour", kind: .tips)
    static let family = Self(id: "lyon.marionette.family.monthly", venue: "Lyon", title: "Family seats", kind: .memberships)
    static let lessons = Self(id: "kyoto.koto.lesson.monthly", venue: "Kyoto", title: "Koto lessons", kind: .memberships)
    static let member = Self(id: "capetown.districtsix.member.yearly", venue: "Cape Town", title: "District Six member", kind: .memberships)
    static let setlist = Self(id: "capetown.districtsix.setlist.backstage", venue: "Cape Town", title: "Backstage setlists", kind: .packs)

    static let catalog = [1, 3, 5].compactMap { try? tip(euros: Decimal($0)) }
        + [christmas, koto, mold, kiln, fiddle, loft, family, lessons, member, setlist]
}

@MainActor @Observable
final class VenueDesk {
    static let shared = VenueDesk()
    private(set) var entitlements: Set<String> = []
    struct Receipt: Identifiable, Equatable {
        let id: UInt64
        let offering: Offering
        var label: String { "\(offering.venue) · \(offering.title) · #\(id)" }
    }
    private(set) var tips: [Receipt] = []
    private(set) var products: [String: Product] = [:]
    var selected: Offering?
    var status = "Use the local StoreKit configuration in the Honorarium scheme."
    var busy = false

    private func checkEnvironment() async throws {
        // Even a cached product must never offer a live App Store checkout.
        guard case let .verified(app) = try await AppTransaction.shared, app.environment == .xcode else {
            throw DeskError("Launch from Xcode with Honorarium.storekit selected.")
        }
    }

    func load() async throws {
        // Let the local configuration initialize before checking the signed app transaction.
        let offers = try await Product.products(for: Offering.catalog.map(\.id))
        try await checkEnvironment()
        products = Dictionary(uniqueKeysWithValues: offers.map { ($0.id, $0) })
        await refresh()
        status = "\(products.count) local products · \(entitlements.count) current entitlements"
    }

    func refresh() async {
        var active = Set<String>()
        for await result in StoreKit.Transaction.currentEntitlements {
            guard case let .verified(transaction) = result,
                  transaction.environment == .xcode,
                  transaction.revocationDate == nil, !transaction.isUpgraded,
                  transaction.expirationDate.map({ $0 > .now }) ?? true else { continue }
            active.insert(transaction.productID)
        }
        entitlements = active
    }

    func product(for offering: Offering) async throws -> Product {
        if products.isEmpty { try await load() }
        guard let product = products[offering.id] else { throw DeskError("Product missing from Honorarium.storekit.") }
        return product
    }

    func purchase(_ offering: Offering) async throws -> String {
        guard !busy else { throw DeskError("A checkout is already open.") }
        busy = true
        defer { busy = false }
        let product = try await product(for: offering)
        try await checkEnvironment()
        await refresh()
        guard !entitlements.contains(product.id) else { return "\(offering.title) is already in the wallet." }
        switch try await product.purchase() {
        case .success(let result):
            return try await record(result)
        case .pending: return "Waiting for approval. Check the wallet later."
        case .userCancelled: return "Checkout cancelled."
        @unknown default: throw DeskError("The store returned an unfamiliar purchase state.")
        }
    }

    @discardableResult
    func record(_ result: VerificationResult<StoreKit.Transaction>) async throws -> String {
        guard case let .verified(transaction) = result, transaction.environment == .xcode,
              let item = Offering.catalog.first(where: { $0.id == transaction.productID }) else {
            throw DeskError("The local transaction could not be verified.")
        }
        if transaction.revocationDate != nil {
            tips.removeAll { $0.id == transaction.id }
        } else if item.kind == .tips {
            let receipt = Receipt(id: transaction.id, offering: item)
            if !tips.contains(receipt) { tips.append(receipt) }
        }
        await refresh()
        await transaction.finish()
        if transaction.revocationDate != nil { return "\(item.title) was revoked." }
        return item.kind == .tips ? "Thank you for supporting \(item.venue)." : "\(item.title) · wallet updated"
    }
}

struct HonorariumCounter: View {
    @State private var desk = VenueDesk.shared
    @State private var kind = Offering.Kind.tips

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Venue desk").font(.title2.bold())
            Text(desk.status).foregroundStyle(.secondary)
            Picker("Browse", selection: $kind) {
                ForEach(Offering.Kind.allCases, id: \.self) { Text($0.rawValue).tag($0) }
            }.pickerStyle(.segmented)
            ForEach(Offering.catalog.filter { $0.kind == kind }) { item in
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.title).bold()
                        Text(item.venue).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    if desk.entitlements.contains(item.id) {
                        Label("Owned", systemImage: "checkmark.circle")
                    } else {
                        Button(desk.products[item.id]?.displayPrice ?? "Review") {
                            Task {
                                do {
                                    _ = try await desk.product(for: item)
                                    desk.selected = item
                                } catch { desk.status = error.localizedDescription }
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                }
                Divider()
            }
            Text("Patron wallet").font(.title2.bold())
            ForEach(Offering.catalog.filter { desk.entitlements.contains($0.id) }) { Text($0.title) }
            ForEach(desk.tips) { Text($0.label) }
            Button("Check local entitlements") {
                Task {
                    do { try await desk.load() } catch { desk.status = error.localizedDescription }
                }
            }
        }
        .disabled(desk.busy)
        .confirmationDialog("Local StoreKit checkout", isPresented: Binding(
            get: { desk.selected != nil }, set: { if !$0 { desk.selected = nil } }
        ), titleVisibility: .visible, presenting: desk.selected) { item in
            if let product = desk.products[item.id] {
                Button("Confirm \(item.title) · \(product.displayPrice)") {
                    Task {
                        do { desk.status = try await desk.purchase(item) }
                        catch { desk.status = error.localizedDescription }
                    }
                }
            }
        }
        .task {
            for await result in StoreKit.Transaction.updates {
                do { desk.status = try await desk.record(result) }
                catch { desk.status = error.localizedDescription }
            }
        }
    }
}
