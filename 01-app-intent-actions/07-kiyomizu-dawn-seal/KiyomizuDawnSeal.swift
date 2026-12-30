import AppIntents
import Foundation
import MultivitaminSupport

public struct SealDawnSweep: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Seal the dawn sweep"
    @Parameter(title: "Sweep evidence") var proof: EvidenceEntity

    @MainActor public func perform() async throws
        -> some IntentResult & ReturnsValue<CertificateEntity> & ProvidesDialog {
        guard proof.source == .stones else { throw DeskError("Select the stone path checklist.") }
        try await requestConfirmation(actionName: .create, dialog: "Seal \(proof.source.record)?")
        let seal = try SealDesk.shared.issue(proof.source, grade: .merit, citation: "Dawn sweep")
        return .result(value: CertificateEntity(seal: seal), dialog: "Sealed for \(seal.evidence.witness).")
    }
}

enum F01E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = SealDawnSweep()
        action.proof = EvidenceEntity(source: .stones)
        return "For \(action.proof.source.witness)\n\(action.proof.source.record)\nWorkshop only"
    }
}
