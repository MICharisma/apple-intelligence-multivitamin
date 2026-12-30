import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ComparePosterRun: AppIntent {
    static let title: LocalizedStringResource = "Compare the Palermo triptych"
    static let description = IntentDescription("Read the three positions in order without assigning a score.")
    func perform() async throws -> some IntentResult & ReturnsValue<[String]> {
        .result(value: ["Left · indigo curl", "Centre · orange curl in reverse", "Right · indigo curl"])
    }
}

enum F08E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: poster-series-critique",
            "description: Guide a comparative critique of the Palermo festival poster triptych.",
            "---"
        ].joined(separator: "\n")
        let guidance = [
            "Use ComparePosterRun to lay out the three posters before scoring any single sheet. Ask which repetition holds the series together and which variation interrupts it.",
            "Only after comparing, use BeginCritique with PAL-3 for the print rubric. Keep observations about a single poster separate from judgments about the series.",
            "If the curator cannot identify all three positions, ask for the missing proof. Do not supply an invented mark.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
