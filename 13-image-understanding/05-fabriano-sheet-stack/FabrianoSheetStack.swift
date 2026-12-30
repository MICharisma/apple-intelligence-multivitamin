import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct StackCount {
    @Guide(.range(0...24)) var stacks: Int
    var partlyHidden: Bool
}

enum F13E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let stacks = try input.photo()
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let count = try await session.respond(generating: StackCount.self) {
            "Count the separate paper stacks. Mark partly hidden if the boundaries are uncertain."
            Attachment(stacks)
        }.content
        guard !count.partlyHidden, count.stacks > 0 else { return "Check the cart by hand. No credit suggested." }
        return "Check \(count.stacks) stacks × 12 → \(count.stacks * 12) sheets proposed."
    }
}
