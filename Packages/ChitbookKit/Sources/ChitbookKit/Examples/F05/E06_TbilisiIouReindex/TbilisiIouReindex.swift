import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport

struct QuinceIndex {
    // region: cssearchableindex-1
    // focus: rows.partition
    static func split(_ marks: [Chit]) -> ([String], [ChitEntity]) {
        var rows = marks.filter { $0.workshop == .printRoom }
        let pivot = rows.partition { !$0.closed }
        return (rows[..<pivot].map(\.id), rows[pivot...].map(ChitEntity.init))
    // endregion: cssearchableindex-1
    }
}

enum F05E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let (closed, current) = QuinceIndex.split(Ledger.shared.book)
        let index = CSSearchableIndex.default()
        let remove = input.removeFromIndex ? closed + current.map(\.id) : closed
        if !remove.isEmpty {
            // region: deleteappentities-2
            // focus: identifiedBy: remove
            try await index.deleteAppEntities(identifiedBy: remove, ofType: ChitEntity.self)
            // endregion: deleteappentities-2
        }
        guard !input.removeFromIndex else { return "Removed \(remove.count) print-room slips." }
        if !current.isEmpty {
            // region: indexappentities-3
            // focus: indexAppEntities(current)
            try await index.indexAppEntities(current)
            // endregion: indexappentities-3
        }
        return "Removed \(closed.count) · indexed \(current.count). Record another hour in F01E06."
    }
}
