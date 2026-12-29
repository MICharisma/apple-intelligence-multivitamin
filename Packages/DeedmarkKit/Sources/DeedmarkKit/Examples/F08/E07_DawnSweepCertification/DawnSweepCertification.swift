import AppIntents
import Foundation
import MultivitaminSupport

enum F08E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: dawn-sweep-certification",
            // region: skill-md-1
            // focus: Help a volunteer review the Kiyom
            "description: Help a volunteer review the Kiyomizu stone path photograph and issue a private dawn-sweep citation.",
            // endregion: skill-md-1
            "---"
        ].joined(separator: "\n")
        let guidance = [
            // region: tool-selection-2
            // focus: visible dawn checklist
            "Ask which landing the volunteer swept. Resolve the visible dawn checklist and ask the volunteer to compare it with the selected photograph. Stop if the path or witness differs.",
            // endregion: tool-selection-2
            // region: skill-guidance-3
            // focus: CommitCitation
            "Use DraftCitation with that evidence. Read its wording and witness. On approval pass the same draft to CommitCitation. Wait for confirmation and return the resulting seal reference.",
            // endregion: skill-guidance-3
            "Keep the photo private. If the wording needs correction, return to the draft instead of issuing another certificate.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
