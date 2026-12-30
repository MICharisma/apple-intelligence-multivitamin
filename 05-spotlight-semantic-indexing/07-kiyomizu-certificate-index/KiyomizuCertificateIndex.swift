import AppIntents
import CoreSpotlight
import Foundation
import MultivitaminSupport
import UniformTypeIdentifiers

extension CertificateEntity: IndexedEntity {
    public var attributeSet: CSSearchableItemAttributeSet {
        let fields = CSSearchableItemAttributeSet(contentType: .item)
        fields.title = "Kiyomizu · dawn sweep"
        fields.keywords = ["stone path", "gate", "sweep"]
        return fields
    }

    public var hideInSpotlight: Bool { seal.revocation != nil }
}

enum F05E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let index = CSSearchableIndex.default()
        guard !input.removeFromIndex, let current = SealDesk.shared.active(for: .stones) else {
            try await index.deleteAppEntities(ofType: CertificateEntity.self)
            return "No path seal listed. Issue a certificate for the Kiyomizu checklist first."
        }
        try await index.indexAppEntities([CertificateEntity(seal: current)])
        return "Search for stone path."
    }
}
