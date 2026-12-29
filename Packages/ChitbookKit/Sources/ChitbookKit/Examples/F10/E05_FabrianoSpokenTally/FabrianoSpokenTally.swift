import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: languagemodelsession-1
        // focus: try ModelCheck.local()
        let session = LanguageModelSession(model: try ModelCheck.local())
        // endregion: languagemodelsession-1
        // region: respond-to-2
        // focus: session.respond(to:
        do {
            let answer = try await session.respond(to:
                "Write one short paper mill tally. Keep the count and the unit unchanged. Note: \(input.text)", contextOptions: .init()
        // endregion: respond-to-2
            )
            return "Draft only · \(answer.content)"
        } catch LanguageModelError.guardrailViolation {
            return "The model could not draft a slip. Enter the count at the desk. No credit was added."
        } catch LanguageModelError.refusal {
            return "No rewrite. Check the sheet count manually."
        }
    }
}
