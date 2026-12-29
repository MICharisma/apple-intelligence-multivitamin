import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct CardReading {
    @Guide(.range(0...12)) var marks: Int
    var legible: Bool
}

enum F13E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: attachment-1
        // focus: .label("second-card")
        let evidence = Attachment(try input.photo()).label("second-card")
        // endregion: attachment-1
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let card = try await session.respond(generating: CardReading.self) {
            "Count the tally strokes beside SECOND CARD. A blank or illegible card needs review."
            evidence
        }.content
        let open = Ledger.shared.open(at: .shearing)
        // region: generable-2
        // focus: $0.amount == card.marks
        guard card.legible, card.marks > 0, let match = open.first(where: { $0.amount == card.marks }) else {
            return "No reliable match. Keep both records."
        }
        // endregion: generable-2
        return "Compare \(card.marks) strokes with \(match.id) · \(match.line)"
    }
}
