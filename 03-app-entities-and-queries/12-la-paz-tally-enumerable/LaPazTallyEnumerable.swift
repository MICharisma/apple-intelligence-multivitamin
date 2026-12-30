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
        try await allEntities().filter { identifiers.contains($0.id) }
    }

    func allEntities() async throws -> [TallyEntity] {
        [TallyEntity(id: "fringe", spoken: "Two fringes for Elena"),
         TallyEntity(id: "border", spoken: "One blue border for Luz"),
         TallyEntity(id: "warp", spoken: "Three warp marks for Rosa")]
    }
}

enum F03E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await TallyList().allEntities().map(\.spoken).joined(separator: "\n")
    }
}
