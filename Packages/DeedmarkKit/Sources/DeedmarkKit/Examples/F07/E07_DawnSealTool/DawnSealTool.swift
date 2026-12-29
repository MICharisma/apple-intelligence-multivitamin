import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReviewDawnPhoto: AppIntent {
    static let title: LocalizedStringResource = "Review a dawn sweep for sealing"
    static let description = IntentDescription("Use the visible checklist only after a person verifies the path photograph.")
    // region: intentmodes-1
    // focus: .foreground
    static let supportedModes: IntentModes = .foreground
    // endregion: intentmodes-1
    @Parameter(title: "Checklist in view") var proof: EvidenceEntity

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<CertificateEntity> {
        guard proof.source == .stones else { throw DeskError("Choose the stone path.") }
        // region: requestconfirmation-2
        // focus: proof.source.witness
        try await requestConfirmation(actionName: .create, dialog: "Confirm the dawn sweep for \(proof.source.witness)?")
        // endregion: requestconfirmation-2
        let result = try SealDesk.shared.issue(proof.source, grade: .merit, citation: "Dawn sweep")
        return .result(value: CertificateEntity(seal: result))
    }
}

enum F07E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let review = ReviewDawnPhoto()
        review.proof = EvidenceEntity(source: .stones)
        return "Confirm \(review.proof.source.witness)’s checklist?\n\(review.proof.source.record)"
    }
}
