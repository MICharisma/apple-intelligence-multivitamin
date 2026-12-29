import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

extension OfferingEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        // region: indexedentity-1
        // focus: defaultAttributeSet
        let attributes = defaultAttributeSet
        // endregion: indexedentity-1
        attributes.title = "\(venue) · \(title)"
        // region: cssearchableitemattributeset-2
        // focus: attributes.keywords
        attributes.keywords = id == Offering.christmas.id ? ["Christmas", "Belém", "Natal"] : [venue]
        // endregion: cssearchableitemattributeset-2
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
        // region: indexappentities-3
        // focus: indexAppEntities([pack], priority: 1)
        try await index.indexAppEntities([pack], priority: 1)
        // endregion: indexappentities-3
        return "Indexed \(pack.title). Search for Natal in Spotlight."
    }
}
