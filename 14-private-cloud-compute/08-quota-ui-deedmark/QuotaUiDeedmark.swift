import Foundation
import FoundationModels
import MultivitaminSupport

enum F14E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = PrivateCloudComputeLanguageModel()
        guard model.isAvailable else { return "No cloud service available. The ceremony can continue by hand." }
        let usage = model.quotaUsage
        let state = switch usage.status {
        case .limitReached: "Daily limit reached"
        case .belowLimit(let info): info.isApproachingLimit ? "Approaching the limit" : "Below the limit"
        @unknown default: "Usage status unavailable"
        }
        guard let reset = usage.resetDate else { return state }
        return "\(state) · resets \(reset.formatted(date: .abbreviated, time: .shortened))"
    }
}
