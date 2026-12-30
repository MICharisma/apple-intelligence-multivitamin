import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ComparePosterRun: AppIntent {
    static let title: LocalizedStringResource = "Compare the Palermo triptych"
    static let description = IntentDescription("Read the three positions in order without assigning a score.")
    // region: three-positions
    // focus: Centre · orange curl in reverse
    func perform() async throws -> some IntentResult & ReturnsValue<[String]> {
        .result(value: ["Left · indigo curl", "Centre · orange curl in reverse", "Right · indigo curl"])
    // endregion: three-positions
    }
}

enum F08E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: poster-series-critique",
            // region: skill-md-1
            // focus: comparative critique
            "description: Guide a comparative critique of the Palermo festival poster triptych.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: ComparePosterRun
            "Use ComparePosterRun to lay out the three posters before scoring any single sheet. Ask which repetition holds the series together and which variation interrupts it.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: Only after comparing
            "Only after comparing, use BeginCritique with PAL-3 for the print rubric. Keep observations about a single poster separate from judgments about the series.",
            // endregion: skill-guidance-3
            "If the curator cannot identify all three positions, ask for the missing proof. Do not supply an invented mark.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
