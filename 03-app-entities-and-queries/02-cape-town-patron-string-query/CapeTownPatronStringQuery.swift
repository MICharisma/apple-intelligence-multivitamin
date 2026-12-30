import AppIntents
import Foundation
import MultivitaminSupport

struct PatronEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Listening room patron")
    static let defaultQuery = PatronSearch()
    let id: String
    let stage: String
    let name: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(stage)", subtitle: "\(name)") }
}

struct PatronSearch: EntityStringQuery {
    let members = [PatronEntity(id: "room-8", stage: "T. Keys", name: "Thandiwe Nkosi"),
                   PatronEntity(id: "room-9", stage: "Blue Glass", name: "Mira Daniels")]

    func entities(for identifiers: [String]) async throws -> [PatronEntity] {
        members.filter { identifiers.contains($0.id) }
    }

    func entities(matching string: String) async throws -> [PatronEntity] {
        let parts = string.split(whereSeparator: { !$0.isLetter })
        return members.filter { member in
            let names = "\(member.stage) \(member.name)"
            return !parts.isEmpty && parts.allSatisfy { names.localizedStandardContains(String($0)) }
        }
    }

    func suggestedEntities() async throws -> [PatronEntity] { members }
}

enum F03E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let matches = try await PatronSearch().entities(matching: input.text)
        return matches.isEmpty ? "No patron matches." : matches.map { "\($0.stage) · \($0.name)" }.joined(separator: "\n")
    }
}
