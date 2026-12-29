import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension CertificateEntity: IndexedEntity {
    public var attributeSet: CSSearchableItemAttributeSet {
        // region: indexedentity-1
        // focus: fields.title
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        fields.title = "Kiyomizu · dawn sweep"
        fields.keywords = ["stone path", "gate", "sweep"]
        // endregion: indexedentity-1
        return fields
    }

    // region: hideinspotlight-2
    // focus: seal.revocation != nil
    public var hideInSpotlight: Bool { seal.revocation != nil }
    // endregion: hideinspotlight-2
}

enum F05E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let index = CSSearchableIndex.default()
        guard !input.removeFromIndex, let current = SealDesk.shared.active(for: .stones) else {
            try await index.deleteAppEntities(ofType: CertificateEntity.self)
            return "No path seal listed. Issue a certificate for the Kiyomizu checklist first."
        }
        // region: indexappentities-3
        // focus: CertificateEntity(seal: current)
        try await index.indexAppEntities([CertificateEntity(seal: current)])
        // endregion: indexappentities-3
        return "Search for stone path."
    }
}
