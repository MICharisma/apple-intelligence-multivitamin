import AppIntents
import Foundation
import MultivitaminSupport

struct TallyEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Spoken shawl tally")
    static let defaultQuery = TallyList()
    let id: String
    let spoken: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(spoken)") }
}

struct TallyList: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [TallyEntity] {
        // region: entityquery-1
        // focus: try await allEntities()
        try await allEntities().filter { identifiers.contains($0.id) }
        // endregion: entityquery-1
    }

    func allEntities() async throws -> [TallyEntity] {
        // region: enumerableentityquery-2
        // focus: TallyEntity(id: "fringe"
        [TallyEntity(id: "fringe", spoken: "Two fringes for Elena"),
         TallyEntity(id: "border", spoken: "One blue border for Luz"),
         TallyEntity(id: "warp", spoken: "Three warp marks for Rosa")]
        // endregion: enumerableentityquery-2
    }
}

enum F03E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await TallyList().allEntities().map(\.spoken).joined(separator: "\n")
    }
}
