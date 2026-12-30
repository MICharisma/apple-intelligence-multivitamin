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

    func entities(matching string: String) async throws -> [CounterpartyEntity] {
        func normalize(_ s: String) -> String {
            (s.applyingTransform(.toLatin, reverse: false) ?? s)
                .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
        }
        let key = normalize(string)
        guard !key.isEmpty else { return [] }
        return Workshop.all.compactMap { desk in
            let alias = desk == .printRoom ? "თბილისი" : ""
            return normalize("\(desk.neighbor) \(desk.name) \(desk.id) \(alias)").contains(key)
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
