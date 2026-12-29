import AppIntents
import Foundation
import MultivitaminSupport

public struct BenchEntity: AppEntity {
    public static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Work on the bench")
    public static let defaultQuery = AccessionQuery()
    let work: Work
    // region: appentity-1
    // focus: work.id
    public var id: String { work.id }
    // endregion: appentity-1
    public var displayRepresentation: DisplayRepresentation { .init(title: "\(work.title)", subtitle: "\(id)") }
}

public struct AccessionQuery: EntityQuery {
    public init() {}
    public func entities(for identifiers: [String]) async throws -> [BenchEntity] {
        // region: entityquery-2
        // focus: Dictionary(uniqueKeysWithValues:
        let shelf = Dictionary(uniqueKeysWithValues: Work.all.map { ($0.id, $0) })
        // endregion: entityquery-2
        // region: compactmap-3
        // focus: identifiers.compactMap
        return identifiers.compactMap { shelf[$0].map(BenchEntity.init) }
        // endregion: compactmap-3
    }

    public func suggestedEntities() async throws -> [BenchEntity] {
        Work.all.map(BenchEntity.init)
    }
}

enum F03E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let ids = input.text.split(separator: " ").map(String.init)
        let works = try await AccessionQuery().entities(for: ids)
        return works.isEmpty ? "No matching accession." : works.map(\.work.title).joined(separator: "\n")
    }
}
