import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension ChitEntity: IndexedEntity {
    var attributeSet: CSSearchableItemAttributeSet {
        // region: indexedentity-1
        // focus: fields.title
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        fields.title = "\(mark.workshop.name) · \(mark.amount) \(mark.workshop.unit)"
        // endregion: indexedentity-1
        fields.keywords = [mark.workshop.id, mark.workshop.unit]
        return fields
    }
    // region: hideinspotlight-2
    // focus: mark.closed
    var hideInSpotlight: Bool { mark.closed }
    // endregion: hideinspotlight-2
}

enum F05E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let book = Ledger.shared
        let index = CSSearchableIndex.default()
        let rows = book.book.filter { $0.workshop == .mill }
        let stale = rows.filter { input.removeFromIndex || $0.closed }.map(\.id)
        if !stale.isEmpty { try await index.deleteAppEntities(identifiedBy: stale, ofType: ChitEntity.self) }
        guard !input.removeFromIndex else { return "Removed \(stale.count) Fabriano slips." }
        // region: indexappentities-3
        // focus: book.open(at: .mill)
        let current = book.open(at: .mill).map(ChitEntity.init)
        // endregion: indexappentities-3
        guard !current.isEmpty else { return "Credit a damp-pack shift in F01E05 first." }
        try await index.indexAppEntities(current)
        return "Indexed \(current.count) mill slips."
    }
}
