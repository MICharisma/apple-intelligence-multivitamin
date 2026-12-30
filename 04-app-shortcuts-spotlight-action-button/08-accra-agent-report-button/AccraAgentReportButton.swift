import AppIntents
import Foundation
import MultivitaminSupport

public struct CheckLatestReport: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Review the latest drainage report"
    @Parameter(title: "Agent report") var report: EvidenceEntity?

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        let choices = try await EvidenceDrawer().suggestedEntities()
        guard let proof = report ?? choices.last(where: { $0.kind == .report }), proof.kind == .report else {
            throw DeskError("No agent report to certify.")
        }
        try await requestConfirmation(actionName: .create, dialog: "\(proof.source.record) Certify it?")
        let seal = try SealDesk.shared.issue(proof.source, grade: .merit, citation: "Culverts A-12", publish: true)
        return .result(dialog: "Filed \(seal.id)")
    }
}

enum F04E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let options = try await EvidenceDrawer().suggestedEntities()
        return options.last { $0.kind == .report }?.source.record ?? "No report to review."
    }
}
