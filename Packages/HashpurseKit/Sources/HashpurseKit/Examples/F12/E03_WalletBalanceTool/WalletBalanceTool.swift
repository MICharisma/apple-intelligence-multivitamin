import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct ChainBalance {
    var chain: String
    var amount: String
    var unit: String
}

struct FerryBalances: Tool {
    let description = "Read the Wellington simulation balances in native units."
    @Generable struct Arguments { var includeReserve: Bool }

    // region: tool-call-1
    // focus: -> [ChainBalance]
    func call(arguments: Arguments) async throws -> [ChainBalance] {
    // endregion: tool-call-1
        balances(includeReserve: arguments.includeReserve)
    }

    func balances(includeReserve: Bool) -> [ChainBalance] {
        var rows: [(ChainID, Int64)] = [(.base, Bounty.ferry.funding.units), (.lightning, 7_500)]
        if includeReserve { rows.append((.bitcoin, 7_500)) }
        // region: generable-2
        // focus: unit: chain.unit
        return rows.map { chain, value in
            ChainBalance(chain: chain.rawValue, amount: String(value), unit: chain.unit)
        }
        // endregion: generable-2
    }
}

enum F12E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let tool = FerryBalances()
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [tool])
        let reply = try await session.respond(to: """
            Use FerryBalances with the reserve. In one sentence, explain why these units cannot be added.
            Do not quote any amounts.
            """)
        // region: tool-output-3
        // focus: tool.balances(includeReserve: true)
        let rows = tool.balances(includeReserve: true).map { "\($0.chain) · \($0.amount) \($0.unit)" }
        let note = reply.content.contains(where: \.isNumber) ? "Keep each rail in its own unit." : reply.content
        return ([ModelCheck.trace(session)] + rows + [note]).joined(separator: "\n")
        // endregion: tool-output-3
    }
}
