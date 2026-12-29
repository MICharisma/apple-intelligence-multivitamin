import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

extension BenchEntity: IndexedEntity {
    public var attributeSet: CSSearchableItemAttributeSet {
        let fields = defaultAttributeSet
        // region: cssearchableitemattributeset-1
        // focus: work.medium.criteria
        fields.keywords = [id, work.medium.rawValue] + work.medium.criteria
        // endregion: cssearchableitemattributeset-1
        fields.contentDescription = work.observation
        return fields
    }
}

enum F05E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let item = BenchEntity(work: .plate)
        let index = CSSearchableIndex.default()
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [item.id], ofType: BenchEntity.self)
            return "Removed \(item.id)."
        }
        // region: indexappentities-2
        // focus: indexAppEntities([item])
        try await index.indexAppEntities([item])
        // endregion: indexappentities-2
        return item.attributeSet.keywords?.joined(separator: " · ") ?? item.id
    }
}
