import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = SystemLanguageModel.default
        let original = "Advanced koto practice · crossing the strings and alternating hands."
        // region: systemlanguagemodel-1
        // focus: switch model.availability
        switch model.availability {
        // endregion: systemlanguagemodel-1
        case .available:
            // region: languagemodelsession-2
            // focus: model: model
            let session = LanguageModelSession(model: model)
            do {
                return try await session.respond(to: "Write a short label for this music lesson. \(original)", contextOptions: .init()).content
            } catch LanguageModelError.guardrailViolation {
                return original
            }
            // endregion: languagemodelsession-2
        // region: availability-3
        // focus: .unavailable(.modelNotReady)
        case .unavailable(.modelNotReady): return "\(original)\nThe model is preparing."
        case .unavailable(.appleIntelligenceNotEnabled): return "\(original)\nApple Intelligence is off."
        case .unavailable(.deviceNotEligible): return "\(original)\nUsing the standard label on this device."
        case .unavailable: return original
        // endregion: availability-3
        }
    }
}
