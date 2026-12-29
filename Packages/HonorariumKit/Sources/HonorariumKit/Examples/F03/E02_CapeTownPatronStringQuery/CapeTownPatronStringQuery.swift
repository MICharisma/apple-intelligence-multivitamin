import AppIntents
import Foundation
import MultivitaminSupport

struct PatronEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Listening room patron")
    static let defaultQuery = PatronSearch()
    let id: String
    let stage: String
    let name: String
    // region: displayrepresentation-1
    // focus: subtitle:
    var displayRepresentation: DisplayRepresentation { .init(title: "\(stage)", subtitle: "\(name)") }
    // endregion: displayrepresentation-1
}

struct PatronSearch: EntityStringQuery {
    let members = [PatronEntity(id: "room-8", stage: "T. Keys", name: "Thandiwe Nkosi"),
                   PatronEntity(id: "room-9", stage: "Blue Glass", name: "Mira Daniels")]

    func entities(for identifiers: [String]) async throws -> [PatronEntity] {
        members.filter { identifiers.contains($0.id) }
    }

    // region: entitystringquery-2
    // focus: entities(matching string: String)
    func entities(matching string: String) async throws -> [PatronEntity] {
    // endregion: entitystringquery-2
        let parts = string.split(whereSeparator: { !$0.isLetter })
        // region: localizedstandardcontains-3
        // focus: parts.allSatisfy
        return members.filter { member in
            let names = "\(member.stage) \(member.name)"
            return !parts.isEmpty && parts.allSatisfy { names.localizedStandardContains(String($0)) }
        }
        // endregion: localizedstandardcontains-3
    }

    func suggestedEntities() async throws -> [PatronEntity] { members }
}

enum F03E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let matches = try await PatronSearch().entities(matching: input.text)
        return matches.isEmpty ? "No patron matches." : matches.map { "\($0.stage) · \($0.name)" }.joined(separator: "\n")
    }
}
