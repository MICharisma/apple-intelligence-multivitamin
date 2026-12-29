import Foundation
import FoundationModels
import MultivitaminSupport

enum F18E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let rules = Instructions("Write one warm thank-you for the Belém counter. Keep tipping optional.")
        // region: tokencount-for-1
        // focus: model.tokenCount(for: rules)
        let fixed = try await model.tokenCount(for: rules)
        // endregion: tokencount-for-1
        // region: tokencount-for-2
        // focus: model.tokenCount(for: input.text)
        let moving = try await model.tokenCount(for: input.text)
        // endregion: tokencount-for-2
        let reserve = 120
        let remaining = model.contextSize - fixed - moving - reserve
        return "Instructions · \(fixed)\nPrompt · \(moving)\nReserved for copy · \(reserve)\nEstimated room · \(remaining)"
    }
}
