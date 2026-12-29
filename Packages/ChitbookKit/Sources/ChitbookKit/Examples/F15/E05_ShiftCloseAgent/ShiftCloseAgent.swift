import Foundation
import FoundationModels
import MultivitaminSupport

struct MillWindow: Tool {
    let description = "Read the two open slips for this rack."
    let ledger: Ledger
    @Generable struct Arguments { @Guide(.anyOf(["Fabriano"])) var mill: String }

    func call(arguments: Arguments) async throws -> [String] {
        await ledger.open(at: .mill).map(\.line)
    }
}

struct CloseRack: Tool {
    let description = "Close the approved rack if the proposed labels and count match."
    let ledger: Ledger
    typealias Arguments = SettlementProposal

    func call(arguments: SettlementProposal) async throws -> String {
        // region: tool-call-1
        // focus: arguments.sheets == 24
        guard arguments.credit == "rack-a", arguments.debt == "rack-b", arguments.sheets == 24 else {
            return "Proposal differs from the approved pair."
        }
        // endregion: tool-call-1
        return try await MainActor.run {
            let rows = ledger.open(at: .mill)
            guard rows.count == 2, rows[0].amount == 24, rows[1].amount == -24,
                  rows.map(\.note) == ["rack-a", "rack-b"] else { return "No open pair." }
            return try ledger.settle(rows[0].id, against: rows[1].id)
        }
    }
}

enum F15E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let ledger = Ledger()
        try ledger.post(24, at: .mill, note: "rack-a")
        try ledger.post(-24, at: .mill, note: "rack-b")
        // region: languagemodelsession-2
        // focus: tools: [MillWindow
        let reader = LanguageModelSession(model: try ModelCheck.local(), tools: [MillWindow(ledger: ledger)])
        // endregion: languagemodelsession-2
        let proposal = try await reader.respond(to: "Use MillWindow at Fabriano and propose one match.", generating: SettlementProposal.self)
        // region: tool-call-3
        // focus: close.call(arguments: proposal.content)
        let close = CloseRack(ledger: ledger)
        return try await close.call(arguments: proposal.content)
        // endregion: tool-call-3
    }
}
