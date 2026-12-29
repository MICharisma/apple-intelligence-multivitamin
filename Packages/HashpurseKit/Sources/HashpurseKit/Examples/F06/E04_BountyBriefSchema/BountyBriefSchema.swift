import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

struct ReadPatchAttachment: AppIntent {
    static let title: LocalizedStringResource = "Inspect a simulated firmware brief"
    // region: intentfile-1
    // focus: supportedContentTypes:
    @Parameter(title: "Bounty document", supportedContentTypes: [.json]) var attachment: IntentFile
    // endregion: intentfile-1

    static func review(_ bytes: Data) throws -> String {
        // region: jsondecoder-2
        // focus: decode(DeskHandoff.self
        let file = try JSONDecoder().decode(DeskHandoff.self, from: bytes)
        try file.validate(for: .hashpurse)
        // endregion: jsondecoder-2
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
        // region: transferable-3
        // focus: legs.enumerated()
        var graph = ["funding": funding.chain.rawValue, "escrow": String(funding.units)]
        for (i, leg) in legs.enumerated() {
            graph["leg-\(i)"] = "\(leg.address.id) · \(leg.units) \(leg.chain.unit)"
        }
        return graph
        // endregion: transferable-3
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
