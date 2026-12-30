import AppIntents
import Foundation
import MultivitaminSupport

struct SealPuppetRepair: AppIntent {
    static let title: LocalizedStringResource = "Confirm the Lyon wrist repair"
    @Parameter(title: "Repair thread") var thread: EvidenceEntity

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<CertificateEntity> {
        let record = thread.source
        guard record == .thread else { throw DeskError("Select the Lyon repair thread.") }
        try await requestConfirmation(actionName: .create, dialog: "\(record.record) Seal this for \(record.witness)?")
        let seal = try SealDesk.shared.issue(record, grade: .merit, citation: "Repaired the puppet wrist")
        return .result(value: CertificateEntity(seal: seal))
    }
}

enum F02E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let intent = SealPuppetRepair()
        intent.thread = EvidenceEntity(source: .thread)
        return intent.thread.source.record + "\nWorkshop only"
    }
}
