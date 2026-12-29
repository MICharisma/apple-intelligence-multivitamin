import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = PrivateCloudComputeLanguageModel()
        guard model.isAvailable else { return "No cloud service available. The ceremony can continue by hand." }
        // region: quotausage-1
        // focus: let usage = model.quotaUsage
        let usage = model.quotaUsage
        // endregion: quotausage-1
        let state = switch usage.status {
        case .limitReached: "Daily limit reached"
        case .belowLimit(let info): info.isApproachingLimit ? "Approaching the limit" : "Below the limit"
        @unknown default: "Usage status unavailable"
        }
        // region: resetdate-2
        // focus: usage.resetDate
        guard let reset = usage.resetDate else { return state }
        // endregion: resetdate-2
        return "\(state) · resets \(reset.formatted(date: .abbreviated, time: .shortened))"
    }
}
