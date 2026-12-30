import AppIntents
import Foundation
import MultivitaminSupport

struct ChitEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Workshop mark")
    static let defaultQuery = ChitQuery()
    let mark: Chit
    var id: String { mark.id }
    var displayRepresentation: DisplayRepresentation {
        .init(title: "\(mark.line)", subtitle: "\(mark.workshop.name)",
              image: .init(systemName: mark.closed ? "checkmark.circle" : "book"))
    }
}

struct ChitQuery: EntityQuery {
    @MainActor func entities(for identifiers: [String]) async throws -> [ChitEntity] {
        Ledger.shared.book.filter { identifiers.contains($0.id) }.map(ChitEntity.init)
    }

    @MainActor func suggestedEntities() async throws -> [ChitEntity] {
        Ledger.shared.open(at: .mill).map(ChitEntity.init)
    }
}

enum F03E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let suggestions = try await ChitQuery().suggestedEntities()
        if suggestions.isEmpty { return "Credit a damp-pack shift in F01E05, then look here again." }
        return suggestions.map(\.mark.line).joined(separator: "\n")
    }
}
