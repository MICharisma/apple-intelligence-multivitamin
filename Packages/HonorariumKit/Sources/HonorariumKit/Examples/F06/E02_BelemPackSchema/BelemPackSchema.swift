import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

// region: appentity-schema-1
// focus: .files.file
@AppEntity(schema: .files.file)
// endregion: appentity-schema-1
struct PackDocument: FileEntity {
    static let defaultQuery = PackFiles()
    static let supportedContentTypes: [UTType] = [.json]
    let id: FileEntityIdentifier
    @Property(title: "Created") var creationDate: Date?
    @Property(title: "Modified") var fileModificationDate: Date?
    var displayRepresentation: DisplayRepresentation { .init(title: "Belém Christmas pack") }

    init() {
        // region: fileentityidentifier-2
        // focus: .draft(identifier: Offering.christmas.id)
        id = .draft(identifier: Offering.christmas.id)
        // endregion: fileentityidentifier-2
    }
}

struct PackFiles: EntityStringQuery {
    func entities(for identifiers: [FileEntityIdentifier]) async throws -> [PackDocument] {
        identifiers.contains(PackDocument().id) ? [PackDocument()] : []
    }
    func entities(matching string: String) async throws -> [PackDocument] {
        "Belém Christmas pack".localizedStandardContains(string) ? [PackDocument()] : []
    }
    func suggestedEntities() async throws -> [PackDocument] { [PackDocument()] }
}

enum F06E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let pack = PackDocument()
        guard let id = pack.id.draftIdentifier else { throw DeskError("Expected the Christmas draft.") }
        // region: transferable-3
        // focus: to: .paintedBench
        return try DeskHandoff(.offering, reference: id, from: .honorarium, to: .paintedBench,
                               fields: ["title": Offering.christmas.title, "venue": Offering.christmas.venue]).jsonText()
        // endregion: transferable-3
    }
}
