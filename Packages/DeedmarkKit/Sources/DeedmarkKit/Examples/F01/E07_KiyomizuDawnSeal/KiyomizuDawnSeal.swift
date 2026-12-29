import AppIntents
import Foundation
import MultivitaminSupport

public struct SealDawnSweep: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Seal the dawn sweep"
    // region: parameter-1
    // focus: var proof: EvidenceEntity
    @Parameter(title: "Sweep evidence") var proof: EvidenceEntity
    // endregion: parameter-1

    @MainActor public func perform() async throws
        // region: returnsvalue-2
        // focus: ReturnsValue<CertificateEntity> & ProvidesDialog
        -> some IntentResult & ReturnsValue<CertificateEntity> & ProvidesDialog {
        // endregion: returnsvalue-2
        guard proof.source == .stones else { throw DeskError("Select the stone path checklist.") }
        try await requestConfirmation(actionName: .create, dialog: "Seal \(proof.source.record)?")
        let seal = try SealDesk.shared.issue(proof.source, grade: .merit, citation: "Dawn sweep")
        // region: result-value-dialog-3
        // focus: CertificateEntity(seal: seal)
        return .result(value: CertificateEntity(seal: seal), dialog: "Sealed for \(seal.evidence.witness).")
        // endregion: result-value-dialog-3
    }
}

enum F01E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = SealDawnSweep()
        action.proof = EvidenceEntity(source: .stones)
        return "For \(action.proof.source.witness)\n\(action.proof.source.record)\nWorkshop only"
    }
}
