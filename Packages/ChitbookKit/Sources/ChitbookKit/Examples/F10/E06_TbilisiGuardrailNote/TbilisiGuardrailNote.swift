import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        do {
            let result = try await session.respond(to: "Reduce this note to a neutral job and duration. Omit personal details. \(input.text)", contextOptions: .init())
            return result.content
        // region: languagemodelerror-1
        // focus: catch LanguageModelError.guardrailViolation
        } catch LanguageModelError.guardrailViolation {
            return "Write only the print job and its hours in the ledger."
        // endregion: languagemodelerror-1
        // region: languagemodelerror-2
        // focus: catch LanguageModelError.refusal
        } catch LanguageModelError.refusal {
            return "No rewrite supplied. Enter a short factual note by hand."
        // endregion: languagemodelerror-2
        }
    }
}
