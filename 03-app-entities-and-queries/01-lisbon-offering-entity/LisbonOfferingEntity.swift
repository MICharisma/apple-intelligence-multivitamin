import AppIntents
import Foundation
import MultivitaminSupport

struct OfferingEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Venue offering")
    static let defaultQuery = OfferingQuery()
    let id: String
    @Property(title: "Offering") var title: String
    @Property(title: "Venue") var venue: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(title)", subtitle: "\(venue)") }

    init(_ item: Offering) {
        id = item.id
        title = item.title
        venue = item.venue
    }
}

struct OfferingQuery: EntityQuery {
    func entities(for identifiers: [String]) async throws -> [OfferingEntity] {
        identifiers.compactMap { id in
            Offering.catalog.first { $0.id == id }.map(OfferingEntity.init)
        }
    }

    func suggestedEntities() async throws -> [OfferingEntity] {
        [OfferingEntity(.christmas), OfferingEntity(.koto), OfferingEntity(.mold)]
    }
}

enum F03E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let shop = OfferingEntity.defaultQuery
        let items = try await shop.suggestedEntities()
        return items.map { "\($0.venue) · \($0.title)" }.joined(separator: "\n")
    }
}
