import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

struct ReadPatchAttachment: AppIntent {
    static let title: LocalizedStringResource = "Inspect a simulated firmware brief"
    @Parameter(title: "Bounty document", supportedContentTypes: [.json]) var attachment: IntentFile

    static func review(_ bytes: Data) throws -> String {
        let file = try JSONDecoder().decode(DeskHandoff.self, from: bytes)
        try file.validate(for: .hashpurse)
        let expected = Bounty.patch
        guard file.kind == .bounty, file.reference == expected.id,
              file.fields == expected.documentFields else { throw DeskError("This is not the Tallinn fixture.") }
        return expected.confirmation
    }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        .result(value: try Self.review(attachment.data))
    }
}

extension Bounty {
    var documentFields: [String: String] {
        var graph = ["funding": funding.chain.rawValue, "escrow": String(funding.units)]
        for (i, leg) in legs.enumerated() {
            graph["leg-\(i)"] = "\(leg.address.id) · \(leg.units) \(leg.chain.unit)"
        }
        return graph
    }
}

enum F06E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let plan = Bounty.patch
        let file = DeskHandoff(.bounty, reference: plan.id, from: .hashpurse, to: .hashpurse,
                               fields: plan.documentFields)
        _ = try ReadPatchAttachment.review(file.data())
        return try file.jsonText()
    }
}
