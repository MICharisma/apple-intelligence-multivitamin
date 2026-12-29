import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

struct ScoreListing: IndexedEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Bench critique")
    static let defaultQuery = ScoreLookup()
    let card: ScoreCard
    var id: String { card.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(card.work.title) · \(card.mean)") }

    var attributeSet: CSSearchableItemAttributeSet {
        let fields = defaultAttributeSet
        // region: indexedentity-1
        // focus: zip(card.work.medium.criteria, card.marks)
        fields.contentDescription = zip(card.work.medium.criteria, card.marks)
            .map { "\($0): \($1)" }.joined(separator: " · ")
        // endregion: indexedentity-1
        return fields
    }
}

struct ScoreLookup: EntityQuery {
    @MainActor func entities(for identifiers: [String]) async throws -> [ScoreListing] {
        // region: entityquery-2
        // focus: CritiqueDesk.shared.cards[$0]
        identifiers.compactMap { CritiqueDesk.shared.cards[$0].map(ScoreListing.init) }
        // endregion: entityquery-2
    }
}

enum F05E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let index = CSSearchableIndex.default()
        let id = Work.panel.id
        if input.removeFromIndex {
            try await index.deleteAppEntities(identifiedBy: [id], ofType: ScoreListing.self)
            return "Removed the panel critique."
        }
        guard let listing = try await ScoreLookup().entities(for: [id]).first else {
            return "Review panel seven in F02E09 first."
        }
        try await index.indexAppEntities([listing])
        return listing.attributeSet.contentDescription ?? id
    }
}
