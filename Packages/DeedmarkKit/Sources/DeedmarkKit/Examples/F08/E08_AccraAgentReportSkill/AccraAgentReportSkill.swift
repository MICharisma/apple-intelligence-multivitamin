import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct GradeDrainageWork: AppIntent {
    static let title: LocalizedStringResource = "Grade the A-12 drainage work"
    static let description = IntentDescription("Apply a reviewer-selected grade to the public A-12 report.")
    @Parameter(title: "Reviewer’s grade") var grade: SealGrade
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: public-seal
        // focus: Public register · A-12 · \(grade.rawValue)
        try await requestConfirmation(actionName: .create, dialog: "Public register · A-12 · \(grade.rawValue)?")
        let certificate = try SealDesk.shared.issue(.silt, grade: grade, citation: "Culverts A-12", publish: true)
        // endregion: public-seal
        return .result(value: certificate.id)
    }
}

enum F08E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: accra-agent-report",
            // region: skill-md-1
            // focus: confirm the grade
            "description: Interpret an Accra drainage agent report and confirm the grade of a culvert certificate.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: distinction requires explicit reviewer approval
            "A witness grade records an observed task, merit recognizes completed work, and distinction requires explicit reviewer approval. A task marked filed is not automatically complete.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: GradeDrainageWork
            "Ask for the report number and the reviewer’s grade. For A-12 use GradeDrainageWork. State that the register is public, read back the grade and wait for confirmation.",
            // endregion: skill-guidance-3
            "If the report is disputed, leave it pending and refer the reviewer to the withdrawal action. Never infer a higher grade from enthusiastic wording.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
