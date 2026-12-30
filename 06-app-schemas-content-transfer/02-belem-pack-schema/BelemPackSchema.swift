import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

@AppEntity(schema: .files.file)
struct PackDocument: FileEntity {
    static let defaultQuery = PackFiles()
    static let supportedContentTypes: [UTType] = [.json]
    let id: FileEntityIdentifier
    @Property(title: "Created") var creationDate: Date?
    @Property(title: "Modified") var fileModificationDate: Date?
    var displayRepresentation: DisplayRepresentation { .init(title: "Belém Christmas pack") }

    init() {
        id = .draft(identifier: Offering.christmas.id)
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
        return try DeskHandoff(.offering, reference: id, from: .honorarium, to: .paintedBench,
                               fields: ["title": Offering.christmas.title, "venue": Offering.christmas.venue]).jsonText()
    }
}
