import AppIntents
import Foundation
import MultivitaminSupport

struct CertifySiltReport: AppIntent {
    static let title: LocalizedStringResource = "Certify the Accra silt report"

    @Parameter(title: "Seal grade", default: .witness) var grade: SealGrade

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        try await requestConfirmation(actionName: .create, dialog: "Seal report A-12 at \(grade.rawValue)?")
        let seal = try SealDesk.shared.issue(.silt, grade: grade, citation: "Culverts A-12", publish: true)
        return .result(value: seal.id)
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
