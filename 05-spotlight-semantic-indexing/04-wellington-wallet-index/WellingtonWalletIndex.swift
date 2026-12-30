import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension WalletEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        fields.title = id
        fields.keywords = Set(addresses.map { $0.chain.family }).sorted()
        return fields
    }
}

enum F05E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let index = CSSearchableIndex.default()
        let id = "Wellington"
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [id], ofType: WalletEntity.self)
            return "Ferry wallet removed."
        }
        guard let wallet = try await WalletShelf().entities(for: [id]).first else { throw DeskError("No ferry wallet.") }
        try await index.indexAppEntities([wallet])
        return "\(id) · \(wallet.attributeSet.keywords?.joined(separator: ", ") ?? "")"
    }
}
