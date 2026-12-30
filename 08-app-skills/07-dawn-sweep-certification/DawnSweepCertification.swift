import AppIntents
import Foundation
import MultivitaminSupport

enum F08E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: dawn-sweep-certification",
            "description: Help a volunteer review the Kiyomizu stone path photograph and issue a private dawn-sweep citation.",
            "---"
        ].joined(separator: "\n")
        let guidance = [
            "Ask which landing the volunteer swept. Resolve the visible dawn checklist and ask the volunteer to compare it with the selected photograph. Stop if the path or witness differs.",
            "Use DraftCitation with that evidence. Read its wording and witness. On approval pass the same draft to CommitCitation. Wait for confirmation and return the resulting seal reference.",
            "Keep the photo private. If the wording needs correction, return to the draft instead of issuing another certificate.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
