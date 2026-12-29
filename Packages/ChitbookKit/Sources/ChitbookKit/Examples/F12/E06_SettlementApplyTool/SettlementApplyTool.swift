import Foundation
import FoundationModels
import MultivitaminSupport

struct MatchBoards: Tool {
    let description = "Match the approved delivery and return of four spruce boards."
    let ledger: Ledger
    let pair: (String, String)

    // region: generable-1
    // focus: struct Arguments
    @Generable struct Arguments {
        @Guide(.anyOf(["delivery"])) var credit: String
        @Guide(.anyOf(["return"])) var debt: String
    }
    // endregion: generable-1

    func call(arguments: Arguments) async throws -> String {
        guard arguments.credit == "delivery", arguments.debt == "return" else { return "Unapproved pair" }
        // region: tool-call-2
        // focus: ledger.settle(pair.0, against: pair.1)
        return try await ledger.settle(pair.0, against: pair.1)
        // endregion: tool-call-2
    }
}

enum F12E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let ledger = Ledger()
        try ledger.post(4, at: .spruce, note: "delivery")
        try ledger.post(-4, at: .spruce, note: "return")
        let approved = ledger.open(at: .spruce)
        let tool = MatchBoards(ledger: ledger, pair: (approved[0].id, approved[1].id))
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [tool])
        _ = try await session.respond(to: "Call MatchBoards once with delivery and return.")
        // region: tool-output-3
        // focus: ledger.open(at: .spruce).isEmpty
        let result = ledger.open(at: .spruce).isEmpty ? "Both marks closed." : "Both marks still open."
        // endregion: tool-output-3
        return "\(ModelCheck.trace(session))\n\(result)"
    }
}
