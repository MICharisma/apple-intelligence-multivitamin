import AppIntents
import Foundation
import MultivitaminSupport

struct CertifySiltReport: AppIntent {
    static let title: LocalizedStringResource = "Certify the Accra silt report"

    // region: appenum-1
    // focus: var grade: SealGrade
    @Parameter(title: "Seal grade", default: .witness) var grade: SealGrade
    // endregion: appenum-1

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: requestconfirmation-2
        // focus: grade.rawValue
        try await requestConfirmation(actionName: .create, dialog: "Seal report A-12 at \(grade.rawValue)?")
        // endregion: requestconfirmation-2
        let seal = try SealDesk.shared.issue(.silt, grade: grade, citation: "Culverts A-12", publish: true)
        // region: returnsvalue-3
        // focus: .result(value: seal.id)
        return .result(value: seal.id)
        // endregion: returnsvalue-3
    }
}

enum F01E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let grade = SealGrade(rawValue: input.text.lowercased()) else {
            throw DeskError(SealGrade.allCases.map(\.rawValue).joined(separator: ", "))
        }
        let action = CertifySiltReport()
        action.grade = grade
        return "\(Evidence.silt.record)\nProposed grade · \(action.grade.rawValue)"
    }
}
