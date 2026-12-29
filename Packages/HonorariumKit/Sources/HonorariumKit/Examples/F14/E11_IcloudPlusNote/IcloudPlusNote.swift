import Foundation
import FoundationModels
import MultivitaminSupport
import SwiftUI

@MainActor func usageOptions() -> AnyView {
    let model = PrivateCloudComputeLanguageModel()
    return AnyView(VStack(alignment: .leading) {
        Text("An iCloud+ plan may increase daily access to Private Cloud Compute. Family seats are sold separately.")
        // region: limitincreasesuggestion-1
        // focus: model.quotaUsage.limitIncreaseSuggestion
        if model.isAvailable, let suggestion = model.quotaUsage.limitIncreaseSuggestion {
        // endregion: limitincreasesuggestion-1
            // region: show-2
            // focus: suggestion.show()
            Button("See iCloud+ options") { suggestion.show() }
            // endregion: show-2
        }
    })
}

enum F14E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = PrivateCloudComputeLanguageModel()
        guard model.isAvailable else { return "Cloud usage status unavailable." }
        return model.quotaUsage.isLimitReached ? "Limit reached. The family pass is unaffected." : "Below the daily limit."
    }
}
