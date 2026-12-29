import AppIntents
import Foundation
import MultivitaminSupport

struct CounterpartyEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Workshop neighbor")
    static let defaultQuery = NeighborSearch()
    let desk: Workshop
    var id: String { desk.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(desk.neighbor) · \(desk.name)") }
}

struct NeighborSearch: EntityStringQuery {
    func entities(for identifiers: [String]) async throws -> [CounterpartyEntity] {
        Workshop.all.filter { identifiers.contains($0.id) }.map(CounterpartyEntity.init)
    }
    func suggestedEntities() async throws -> [CounterpartyEntity] {
        [CounterpartyEntity(desk: .printRoom)]
    }

    // region: entitystringquery-1
    // focus: entities(matching string: String)
    func entities(matching string: String) async throws -> [CounterpartyEntity] {
    // endregion: entitystringquery-1
        func normalize(_ s: String) -> String {
            // region: applyingtransform-2
            // focus: .applyingTransform(.toLatin, reverse: false)
            (s.applyingTransform(.toLatin, reverse: false) ?? s)
                .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            // endregion: applyingtransform-2
        }
        let key = normalize(string)
        guard !key.isEmpty else { return [] }
        return Workshop.all.compactMap { desk in
            let alias = desk == .printRoom ? "თბილისი" : ""
            // region: compactmap-3
            // focus: .contains(key)
            return normalize("\(desk.neighbor) \(desk.name) \(desk.id) \(alias)").contains(key)
            // endregion: compactmap-3
                ? CounterpartyEntity(desk: desk) : nil
        }
    }
}

enum F03E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let people = try await NeighborSearch().entities(matching: input.text)
        return people.isEmpty ? "No matching neighbor." : people.map(\.desk.neighbor).joined(separator: "\n")
    }
}
