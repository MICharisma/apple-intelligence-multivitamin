import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

struct QuinceIndex {
    static func split(_ marks: [Chit]) -> ([String], [ChitEntity]) {
        var rows = marks.filter { $0.workshop == .printRoom }
        let pivot = rows.partition { !$0.closed }
        return (rows[..<pivot].map(\.id), rows[pivot...].map(ChitEntity.init))
    }
}

enum F05E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let (closed, current) = QuinceIndex.split(Ledger.shared.book)
        let index = CSSearchableIndex.default()
        let remove = input.removeFromIndex ? closed + current.map(\.id) : closed
        if !remove.isEmpty {
            try await index.deleteAppEntities(identifiedBy: remove, ofType: ChitEntity.self)
        }
        guard !input.removeFromIndex else { return "Removed \(remove.count) print-room slips." }
        if !current.isEmpty {
            try await index.indexAppEntities(current)
        }
        return "Removed \(closed.count) · indexed \(current.count). Record another hour in F01E06."
    }
}
