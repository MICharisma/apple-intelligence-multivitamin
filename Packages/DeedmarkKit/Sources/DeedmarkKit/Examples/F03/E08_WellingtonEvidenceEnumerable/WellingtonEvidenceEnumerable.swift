import AppIntents
import Foundation
import MultivitaminSupport

enum ProofKind: String, AppEnum {
    case photo, thread, report, post
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Evidence source")
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .photo: "Photo", .thread: "Message", .report: "Task report", .post: "Public post"
    ]
}

struct EvidenceEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Witness record")
    static let defaultQuery = EvidenceDrawer()
    let source: Evidence
    var id: String { source.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(source.witness) · \(source.id)") }

    // region: appenum-1
    // focus: var kind: ProofKind
    var kind: ProofKind {
        switch source.kind {
        case .messageThread: .thread
        case .photoAsset: .photo
        case .publicPost: .post
        case .agentTaskReport: .report
        }
    }
    // endregion: appenum-1
}

struct EvidenceDrawer: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [EvidenceEntity] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }

    // region: enumerableentityquery-2
    // focus: Evidence.all.map
    func allEntities() async throws -> [EvidenceEntity] {
        Evidence.all.map(EvidenceEntity.init)
    }
    // endregion: enumerableentityquery-2
}

enum F03E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let photos = try await EvidenceDrawer().allEntities().filter { $0.kind == .photo }
        return photos.map(\.source.record).joined(separator: "\n")
    }
}
