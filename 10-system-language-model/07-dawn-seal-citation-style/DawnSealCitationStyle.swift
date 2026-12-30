import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let rules = Instructions("""
        Write a single line for the Kiyomizu volunteer register.
        Begin with the task, followed by its location.
        Use plain past tense and only facts present in the supplied record.
        Do not infer names, intentions, grades or whether a certificate was issued.
        """)
        let session = LanguageModelSession(model: try ModelCheck.local(), instructions: rules)
        let draft = try await session.respond(to: Prompt(Evidence.stones.record)).content
        guard draft.localizedStandardContains("swept") else { return Evidence.stones.record }
        return draft
    }
}
