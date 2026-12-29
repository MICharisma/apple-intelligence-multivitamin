import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct ChainMemo {
    var summary: String
    @Guide(.count(2)) var rails: [String]
}

enum F16E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model: any LanguageModel
        let label: String
        // region: languagemodel-1
        // focus: WorkshopModels.mlx
        if let load = WorkshopModels.mlx {
            model = try await load()
            label = "MLX"
        } else {
            model = try ModelCheck.local()
            label = "System model · MLX weights absent"
        }
        // endregion: languagemodel-1
        let plan = Bounty.ferry
        let session = LanguageModelSession(model: model)
        // region: generable-2
        // focus: generating: ChainMemo.self
        let memo = try await session.respond(to: "Describe the simulated ferry route. Rails are base and lightning.",
                                             generating: ChainMemo.self).content
        // endregion: generable-2
        let names = memo.rails.map { $0.lowercased() }
        let expected = [plan.funding.chain.rawValue, plan.legs[0].chain.rawValue]
        guard names == expected else { return "\(label) · check routes\n\(plan.confirmation)" }
        return "\(label)\n\(names.joined(separator: " → "))\n\(memo.summary)"
    }
}
