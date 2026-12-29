import AppIntents
import Foundation
import MultivitaminSupport

struct ChitEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Workshop mark")
    static let defaultQuery = ChitQuery()
    let mark: Chit
    var id: String { mark.id }
    // region: displayrepresentation-1
    // focus: mark.closed
    var displayRepresentation: DisplayRepresentation {
        .init(title: "\(mark.line)", subtitle: "\(mark.workshop.name)",
              image: .init(systemName: mark.closed ? "checkmark.circle" : "book"))
    }
    // endregion: displayrepresentation-1
}

struct ChitQuery: EntityQuery {
    @MainActor func entities(for identifiers: [String]) async throws -> [ChitEntity] {
        // region: entityquery-2
        // focus: Ledger.shared.book
        Ledger.shared.book.filter { identifiers.contains($0.id) }.map(ChitEntity.init)
        // endregion: entityquery-2
    }

    @MainActor func suggestedEntities() async throws -> [ChitEntity] {
        // region: suggestedentities-3
        // focus: .open(at: .mill)
        Ledger.shared.open(at: .mill).map(ChitEntity.init)
        // endregion: suggestedentities-3
    }
}

enum F03E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let suggestions = try await ChitQuery().suggestedEntities()
        if suggestions.isEmpty { return "Credit a damp-pack shift in F01E05, then look here again." }
        return suggestions.map(\.mark.line).joined(separator: "\n")
    }
}
