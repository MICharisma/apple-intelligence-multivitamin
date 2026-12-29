import AppIntents
import Foundation
import MultivitaminSupport

struct WalletEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated wallet")
    static let defaultQuery = WalletShelf()
    let id: String
    // region: appentity-1
    // focus: addresses: [ChainAddress]
    let addresses: [ChainAddress]
    // endregion: appentity-1
    var displayRepresentation: DisplayRepresentation { .init(title: "\(id) · \(addresses.count) addresses") }
}

struct WalletShelf: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [WalletEntity] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }

    // region: enumerableentityquery-2
    // focus: allEntities()
    func allEntities() async throws -> [WalletEntity] {
        let hold = Bounty.blade
        return [WalletEntity(id: "Reykjavík", addresses: [hold.funding.address, hold.legs[0].address]),
                WalletEntity(id: "Wellington", addresses: [Bounty.ferry.legs[0].address,
                                                        ChainAddress(chain: .bitcoin, nickname: "crew-fallback")])]
    }
    // endregion: enumerableentityquery-2
}

enum F03E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let wallets = try await WalletShelf().allEntities()
        return wallets.map { "\($0.id) · \($0.addresses.map(\.id).joined(separator: ", "))" }.joined(separator: "\n")
    }
}
