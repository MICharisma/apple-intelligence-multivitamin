import AppIntents
import Foundation
import MultivitaminSupport

enum F08E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: neighbor-iou",
            // region: skill-md-1
            // focus: Help two Lucanas neighbors settle
            "description: Help two Lucanas neighbors settle a second-card favor in the shearing book.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: third neighbor
            "Identify the two original slips. Both must name the same workshop and counterparty, use the same unit and have opposite values. A third neighbor cannot be substituted.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: SettleKnownMarks
            "If either slip is missing, ask for it. Otherwise pass both original marks to SettleKnownMarks and wait for a human confirmation. Report only the pair the tool actually matched.",
            // endregion: skill-guidance-3
            "A closed mark is history. Do not create a fresh IOU to force the match.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
