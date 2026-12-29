import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: instructions-1
        // focus: let rules = Instructions
        let rules = Instructions("""
        Write a single line for the Kiyomizu volunteer register.
        Begin with the task, followed by its location.
        Use plain past tense and only facts present in the supplied record.
        Do not infer names, intentions, grades or whether a certificate was issued.
        """)
        // endregion: instructions-1
        let session = LanguageModelSession(model: try ModelCheck.local(), instructions: rules)
        // region: prompt-2
        // focus: Prompt(Evidence.stones.record)
        let draft = try await session.respond(to: Prompt(Evidence.stones.record)).content
        // endregion: prompt-2
        guard draft.localizedStandardContains("swept") else { return Evidence.stones.record }
        return draft
    }
}
