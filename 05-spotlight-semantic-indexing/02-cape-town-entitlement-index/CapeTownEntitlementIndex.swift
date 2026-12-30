import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension ReceiptEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        fields.title = "District Six member seat"
        fields.contentDescription = "Current annual listening-room access"
        return fields
    }
}

enum F05E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let id = Offering.member.id
        let index = CSSearchableIndex.default()
        await VenueDesk.shared.refresh()
        guard !input.removeFromIndex, VenueDesk.shared.entitlements.contains(id) else {
            try await index.deleteAppEntities(identifiedBy: [id], ofType: ReceiptEntity.self)
            return "No seat is listed. Check for a current membership in the wallet."
        }
        try await index.indexAppEntities([ReceiptEntity(product: id)])
        return "Indexed the current District Six seat."
    }
}
