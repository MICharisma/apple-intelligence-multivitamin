import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = SystemLanguageModel.default
        let original = "Advanced koto practice · crossing the strings and alternating hands."
        switch model.availability {
        case .available:
            let session = LanguageModelSession(model: model)
            do {
                return try await session.respond(to: "Write a short label for this music lesson. \(original)", contextOptions: .init()).content
            } catch LanguageModelError.guardrailViolation {
                return original
            }
        case .unavailable(.modelNotReady): return "\(original)\nThe model is preparing."
        case .unavailable(.appleIntelligenceNotEnabled): return "\(original)\nApple Intelligence is off."
        case .unavailable(.deviceNotEligible): return "\(original)\nUsing the standard label on this device."
        case .unavailable: return original
        }
    }
}
