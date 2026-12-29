import AppIntents
import Foundation
import MultivitaminSupport

struct CitationDraft: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Unsealed citation")
    @Property(title: "Witness record") var proof: EvidenceEntity
    @Property(title: "Proposed wording") var wording: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(wording)") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct DraftCitation: AppIntent {
    static let title: LocalizedStringResource = "Draft an evidence citation"
    static let description = IntentDescription("Prepare text for review without changing the register.")
    @Parameter(title: "Evidence") var proof: EvidenceEntity

    // region: transientappentity-1
    // focus: ReturnsValue<CitationDraft>
    func perform() async throws -> some IntentResult & ReturnsValue<CitationDraft> {
    // endregion: transientappentity-1
        let draft = CitationDraft()
        draft.proof = proof
        draft.wording = proof.source.record
        return .result(value: draft)
    }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct CommitCitation: AppIntent {
    static let title: LocalizedStringResource = "Confirm and seal a citation"
    static let description = IntentDescription("Use the reviewed draft to issue one private workshop certificate.")
    // region: parameter-2
    // focus: var draft: CitationDraft
    @Parameter(title: "Reviewed citation") var draft: CitationDraft
    // endregion: parameter-2

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<CertificateEntity> {
        // region: requestconfirmation-3
        // focus: draft.wording
        try await requestConfirmation(actionName: .create, dialog: "Seal this wording? \(draft.wording)")
        let seal = try SealDesk.shared.issue(draft.proof.source, grade: .merit, citation: draft.wording)
        // endregion: requestconfirmation-3
        return .result(value: CertificateEntity(seal: seal))
    }
}

enum F07E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let draft = DraftCitation()
        draft.proof = EvidenceEntity(source: .thread)
        let proposal = try await draft.perform().value
        return "Draft only · \(proposal?.wording ?? "")\nRegister size · \(SealDesk.shared.seals.count)"
    }
}
