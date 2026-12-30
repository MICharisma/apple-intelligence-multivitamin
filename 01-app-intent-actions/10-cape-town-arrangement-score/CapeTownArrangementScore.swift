import AppIntents
import Foundation
import MultivitaminSupport

struct ScoreListeningRoom: AppIntent {
    static let title: LocalizedStringResource = "Score the District Six arrangement"
    @Parameter(title: "Space",
               description: "How much room do the horns leave for the guitar? Give 0 to 100.",
               default: 88, inclusiveRange: (0, 100)) var space: Int
    @Parameter(title: "Listening note", description: "Name one exchange that supports your mark.")
    var observation: String

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        let card = try CritiqueDesk.shared.assess(.highlife, marks: [90, 84, space], reason: observation)
        return .result(value: card.mean)
    }
}

enum F01E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let score = Int(input.text) else { throw DeskError("Enter a mark from 0 through 100.") }
        let action = ScoreListeningRoom()
        action.space = score
        action.observation = Work.highlife.observation
        _ = try await action.perform()
        return CritiqueDesk.shared.cards[Work.highlife.id]?.summary ?? ""
    }
}
