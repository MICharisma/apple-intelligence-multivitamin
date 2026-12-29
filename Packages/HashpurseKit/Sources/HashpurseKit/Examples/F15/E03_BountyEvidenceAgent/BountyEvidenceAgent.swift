import Foundation
import FoundationModels
import MultivitaminSupport
import Vision

@Generable struct InspectionSlip {
    var showsBlade: Bool
    var referenceVisible: Bool
}

enum F15E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let image = try input.photo()
        #if targetEnvironment(simulator)
        let reader = SimulatorTextReader(photo: image)
        #else
        let reader = OCRTool()
        #endif
        // region: ocrtool-1
        // focus: tools: [reader]
        let local = LanguageModelSession(model: try ModelCheck.visual(), tools: [reader])
        // endregion: ocrtool-1
        let slip = try await local.respond(generating: InspectionSlip.self) {
            "Check for an actual blade and a legible 19 tag. Text alone is insufficient."
            Attachment(image)
        }.content
        guard slip.showsBlade, slip.referenceVisible else { return "Check the blade and its tag in person. No transfer." }
        let plan = Bounty.blade
        let routes = plan.legs.map { $0.chain.rawValue }.joined(separator: ", ")
        let summary = "Blade 19 tag visible. Base simulation. Review these proposed routes: \(routes)."
        // region: lessoninput-confirm-2
        // focus: await input.confirm
        guard await input.confirm("Send this text to Private Cloud Compute?\n\(summary)") else {
            return "Kept on this device."
        }
        // endregion: lessoninput-confirm-2
        // region: languagemodelsession-3
        // focus: model: try ModelCheck.cloud()
        let review = LanguageModelSession(model: try ModelCheck.cloud())
        // endregion: languagemodelsession-3
        let result = try await review.respond(to: summary, contextOptions: .init(reasoningLevel: .moderate))
        return "Review only · \(result.content)\n\(plan.confirmation)"
    }
}
