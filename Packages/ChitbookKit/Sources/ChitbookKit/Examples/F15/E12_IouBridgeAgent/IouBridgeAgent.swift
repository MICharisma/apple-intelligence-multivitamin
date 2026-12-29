import Foundation
import FoundationModels
import MultivitaminCatalog
import MultivitaminSupport

@Generable struct ShawlNote {
    @Guide(description: "One short sentence describing the work, without amounts or prices.") var favor: String
}

enum F15E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let amount = try input.positiveAmount(limit: 100)
        let session = LanguageModelSession(model: try ModelCheck.local())
        let draft = try await session.respond(to: "Draft a La Paz favor note for covering the shawl counter.",
                                               generating: ShawlNote.self).content
        // region: generable-1
        // focus: guard amount > 12
        guard amount > 12 else { return "\(amount) marks · \(draft.favor)" }
        // endregion: generable-1
        // region: deskhandoff-2
        // focus: DeskHandoff(.bridge
        let bridge = DeskHandoff(.bridge, reference: Workshop.shawl.id, from: .chitbook, to: .hashpurse,
                                 fields: ["marks": String(amount), "favor": draft.favor, "action": "Review only"])
        return try bridge.jsonText()
        // endregion: deskhandoff-2
    }
}
