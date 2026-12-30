import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct PlateScores {
    @Guide(.range(0...100)) var line: Int
    @Guide(.range(0...100)) var burr: Int
    @Guide(.range(0...100)) var tone: Int
    var reason: String
    var isPrint: Bool
}

enum F13E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let printImage = try input.photo()
        let result = try await session.respond(generating: PlateScores.self) {
            "Check that this is an intaglio print. Rate line, burr and plate tone. Explain one visible detail."
            Attachment(printImage)
        }.content
        guard result.isPrint else { return "Choose an impression before scoring." }
        let card = try ScoreCard(.plate, marks: [result.line, result.burr, result.tone], reason: result.reason)
        return "Provisional\n\(card.summary)"
    }
}
