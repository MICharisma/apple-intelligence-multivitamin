import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

extension OfferingEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        let attributes = defaultAttributeSet
        attributes.title = "\(venue) · \(title)"
        attributes.keywords = id == Offering.christmas.id ? ["Christmas", "Belém", "Natal"] : [venue]
        return attributes
    }
}

enum F05E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let pack = OfferingEntity(.christmas)
        let index = CSSearchableIndex.default()
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [pack.id], ofType: OfferingEntity.self)
            return "Christmas pack removed."
        }
        try await index.indexAppEntities([pack], priority: 1)
        return "Indexed \(pack.title). Search for Natal in Spotlight."
    }
}
