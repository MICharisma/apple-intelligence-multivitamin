import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        do {
            let result = try await session.respond(to: "Reduce this note to a neutral job and duration. Omit personal details. \(input.text)", contextOptions: .init())
            return result.content
        } catch LanguageModelError.guardrailViolation {
            return "Write only the print job and its hours in the ledger."
        } catch LanguageModelError.refusal {
            return "No rewrite supplied. Enter a short factual note by hand."
        }
    }
}
