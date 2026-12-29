import AppIntents
import Foundation
import MultivitaminSupport

public struct CertificateEntity: AppEntity {
    public static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Deed certificate")
    public static let defaultQuery = CertificateQuery()
    let seal: Certificate
    public var id: String { seal.id }
    public var displayRepresentation: DisplayRepresentation { .init(title: "\(seal.summary)") }
}

public struct CertificateQuery: EntityQuery {
    public init() {}
    @MainActor public func entities(for identifiers: [String]) async throws -> [CertificateEntity] {
        // region: entityquery-1
        // focus: $0.revocation == nil
        SealDesk.shared.seals.filter { $0.revocation == nil && identifiers.contains($0.id) }
            .map(CertificateEntity.init)
        // endregion: entityquery-1
    }

    // region: suggestedentities-2
    // focus: suggestedEntities()
    @MainActor public func suggestedEntities() async throws -> [CertificateEntity] {
        SealDesk.shared.seals.reversed().filter { $0.revocation == nil }
            .prefix(3).map(CertificateEntity.init)
    }
    // endregion: suggestedentities-2
}

enum F03E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let seals = try await CertificateEntity.defaultQuery.suggestedEntities()
        return seals.isEmpty ? "Seal the path checklist at the desk first." : seals.map(\.seal.summary).joined(separator: "\n")
    }
}
