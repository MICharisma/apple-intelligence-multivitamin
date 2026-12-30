import Foundation
import FoundationModels
import MultivitaminSupport

enum F18E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let rules = Instructions("Write one warm thank-you for the Belém counter. Keep tipping optional.")
        let fixed = try await model.tokenCount(for: rules)
        let moving = try await model.tokenCount(for: input.text)
        let reserve = 120
        let remaining = model.contextSize - fixed - moving - reserve
        return "Instructions · \(fixed)\nPrompt · \(moving)\nReserved for copy · \(reserve)\nEstimated room · \(remaining)"
    }
}
