import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

extension ScoreCard {
    func nomination() throws -> DeskHandoff {
        guard canNominate else { throw DeskError("This card needs a mean of at least 85.") }
        return DeskHandoff(.score, reference: work.id, from: .paintedBench, to: .deedmark,
                           fields: ["score": String(mean), "work": work.title, "medium": work.medium.rawValue])
    }
}

enum F06E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let burr = Int(input.text) else { throw DeskError("Enter an integer mark.") }
        let card = try ScoreCard(.plate, marks: [90, burr, 85], reason: Work.plate.observation)
        let nomination = try card.nomination()
        try nomination.validate(for: .deedmark)
        return try nomination.jsonText()
    }
}
