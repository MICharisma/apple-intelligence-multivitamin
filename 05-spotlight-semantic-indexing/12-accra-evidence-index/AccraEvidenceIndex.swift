import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension EvidenceEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        if source == .silt {
            fields.title = "A-12 · Accra drainage"
            fields.contentDescription = "Culvert survey, Ring Road to Market Lane"
        }
        return fields
    }
    var hideInSpotlight: Bool { source != .silt }
}

enum F05E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let report = EvidenceEntity(source: .silt)
        let index = CSSearchableIndex.default()
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [report.id], ofType: EvidenceEntity.self)
            return "A-12 removed."
        }
        try await index.indexAppEntities([report])
        return report.attributeSet.contentDescription ?? report.id
    }
}
