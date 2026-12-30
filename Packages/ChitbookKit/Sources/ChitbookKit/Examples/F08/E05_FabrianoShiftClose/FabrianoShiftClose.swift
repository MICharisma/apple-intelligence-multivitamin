import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct AddMillRack: AppIntent {
    static let title: LocalizedStringResource = "Add a completed mill rack"
    static let description = IntentDescription("Record a single rack at Fabriano Mill in sheets, only on explicit request.")
    // region: sheet-limit
    // focus: inclusiveRange: (1, 500)
    @Parameter(title: "Finished sheets", inclusiveRange: (1, 500)) var sheets: Int
    // endregion: sheet-limit
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        guard (1...500).contains(sheets) else { throw DeskError("Count 1 to 500 sheets.") }
        try await requestConfirmation(actionName: .add, dialog: "Add \(sheets) sheets to Chiara’s rack?")
        return .result(value: try Ledger.shared.post(sheets, at: .mill, note: "Finished rack"))
    }
}

enum F08E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: fabriano-shift-close",
            // region: skill-md-1
            // focus: credit sheets and check what remains open
            "description: Close a Fabriano damp-pack shift, credit sheets and check what remains open.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: AddMillRack
            "The mill counts sheets. Ask how many finished sheets are on this rack if the number is missing. For a new rack, use AddMillRack once. For a question about prior work, use ReadMillBalance instead.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: ReadMillBalance
            "Read back the new balance. A request to check it again calls ReadMillBalance and must not add another rack.",
            // endregion: skill-guidance-3
            // region: skill-guidance-4
            // focus: SettleKnownMarks
            "For a settlement use SettleKnownMarks only with two existing equal and opposite marks from this mill. Read both slips and wait for confirmation. If the second slip is absent, leave the credit open.",
            // endregion: skill-guidance-4
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
