import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

extension BriefEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        let fields = defaultAttributeSet
        guard let plan = Bounty.all.first(where: { $0.id == id }) else { return fields }
        // region: indexedentity-1
        // focus: plan.legs.map
        let routes = plan.legs.map { $0.chain.rawValue.capitalized }.joined(separator: ", ")
        // endregion: indexedentity-1
        fields.title = plan.title
        // region: contentdescription-2
        // focus: fields.contentDescription
        fields.contentDescription = "Simulated \(chain.rawValue.capitalized) hold. Destinations: \(routes)."
        // endregion: contentdescription-2
        return fields
    }
}

enum F05E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let index = CSSearchableIndex.default()
        let plan = Bounty.mapo
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [plan.id], ofType: BriefEntity.self)
            return "Panel listing removed."
        }
        let brief = BriefEntity(plan, released: Purse.shared.released.contains(plan.id))
        try await index.indexAppEntities([brief])
        return brief.attributeSet.contentDescription ?? plan.title
    }
}
