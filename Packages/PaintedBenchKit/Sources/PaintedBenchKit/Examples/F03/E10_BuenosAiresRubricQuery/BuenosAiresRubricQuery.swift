import AppIntents
import Foundation
import MultivitaminSupport

struct RubricEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Poster rubric")
    static let defaultQuery = PosterSearch()
    let id: String
    let title: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(title)") }
}

struct PosterSearch: EntityStringQuery {
    let rubrics = [RubricEntity(id: "line", title: "Línea y tinta"),
                   RubricEntity(id: "type", title: "Peso de la línea"),
                   RubricEntity(id: "color", title: "Tinta y contraste")]

    func entities(for identifiers: [String]) async throws -> [RubricEntity] {
        rubrics.filter { identifiers.contains($0.id) }
    }

    func entities(matching string: String) async throws -> [RubricEntity] {
        // region: entitystringquery-1
        // focus: range(of: string
        rubrics.compactMap { item -> (Int, RubricEntity)? in
            guard let range = item.title.range(of: string, options: [.caseInsensitive, .diacriticInsensitive])
            else { return nil }
        // endregion: entitystringquery-1
            return (item.title.distance(from: item.title.startIndex, to: range.lowerBound), item)
        // region: sorted-2
        // focus: sorted { $0.0 < $1.0 }
        }.sorted { $0.0 < $1.0 }.map(\.1)
        // endregion: sorted-2
    }

    func suggestedEntities() async throws -> [RubricEntity] { rubrics }
}

enum F03E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let hits = try await PosterSearch().entities(matching: input.text)
        return hits.isEmpty ? "No poster rubric matches." : hits.map(\.title).joined(separator: "\n")
    }
}
