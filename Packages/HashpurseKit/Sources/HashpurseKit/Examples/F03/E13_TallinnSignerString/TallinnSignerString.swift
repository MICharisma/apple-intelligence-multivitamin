import AppIntents
import Foundation
import MultivitaminSupport

struct SignerEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Fixture signer")
    static let defaultQuery = SignerSearch()
    let author: String
    let address: ChainAddress
    var id: String { address.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(author) · \(address.chain.rawValue)") }
}

struct SignerSearch: EntityStringQuery {
    let people = [SignerEntity(author: "Liis Kask", address: Bounty.patch.legs[0].address),
                  SignerEntity(author: "Ji-woo Park", address: Bounty.mapo.legs[0].address)]
    func entities(for identifiers: [String]) async throws -> [SignerEntity] {
        people.filter { identifiers.contains($0.id) }
    }

    func entities(matching string: String) async throws -> [SignerEntity] {
        // region: entitystringquery-1
        // focus: split(separator: "<"
        let name = string.split(separator: "<", maxSplits: 1).first?.trimmingCharacters(in: .whitespaces) ?? ""
        // endregion: entitystringquery-1
        guard !name.isEmpty else { return [] }
        // region: localizedstandardcontains-2
        // focus: $0.address.id.localizedStandardContains
        return people.filter {
            $0.author.localizedStandardContains(name) || $0.address.id.localizedStandardContains(name)
        }
        // endregion: localizedstandardcontains-2
    }

    func suggestedEntities() async throws -> [SignerEntity] { people }
}

enum F03E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let hits = try await SignerSearch().entities(matching: input.text)
        return hits.isEmpty ? "No signer found." : hits.map { "\($0.author) · \($0.id)" }.joined(separator: "\n")
    }
}
