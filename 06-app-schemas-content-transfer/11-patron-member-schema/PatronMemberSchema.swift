import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct DoorPass {
    static func memberID(_ payload: String) throws -> String {
        guard let url = URLComponents(string: payload), url.scheme == "honorarium", url.host == "member",
              url.path == "/district-six", let id = url.queryItems?.first(where: { $0.name == "id" })?.value,
              !id.isEmpty else { throw DeskError("Expected a District Six door link.") }
        return id
    }
}

enum F06E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let id = try DoorPass.memberID(input.text)
        guard let member = try await PatronSearch().entities(for: [id]).first else {
            throw DeskError("That member is not on the local door list.")
        }
        return try DeskHandoff(.membership, reference: id, from: .honorarium, to: .honorarium,
                               fields: ["stage": member.stage, "action": "Review current seat"]).jsonText()
    }
}
