import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct RecordPrintShift: AppIntent {
    static let title: LocalizedStringResource = "Record a reviewed Vera shift"
    static let description = IntentDescription("Record an agreed hour balance in the Vera print room.")
    @Parameter(title: "Hours", inclusiveRange: (1, 24)) var hours: Int
    @Parameter(title: "Nino owes Oliwia") var owes: Bool
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        guard (1...24).contains(hours) else { throw DeskError("Use a single shift of 1 to 24 hours.") }
        // region: signed-hours
        // focus: owes ? -hours : hours
        let direction = owes ? "Nino owes Oliwia" : "Oliwia owes Nino"
        try await requestConfirmation(actionName: .add, dialog: "\(direction) \(hours) hours. Record this?")
        return .result(value: try Ledger.shared.post(owes ? -hours : hours, at: .printRoom, note: "Quince proofs"))
        // endregion: signed-hours
    }
}

enum F08E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: quince-overtime",
            // region: skill-md-1
            // focus: who owes whom
            "description: Clarify who owes whom after the quince print run at the Vera print room.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: agreed number of hours
            "Ask who covered the shift and whether the speaker is owed time or owes time. If they give impressions, ask for the agreed number of hours. Never invent a conversion.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: ReadBackIOU
            "When Nino owes Oliwia, use ReadBackIOU for a draft. A positive credit is the opposite direction. Repeat the printer’s name, hours and direction, then use RecordPrintShift only on explicit approval.",
            // endregion: skill-guidance-3
            "Keep the note separate from the amount. A correction to a draft changes no recorded shift.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
