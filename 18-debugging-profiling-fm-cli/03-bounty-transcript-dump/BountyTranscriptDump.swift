import Foundation
import FoundationModels
import MultivitaminSupport

struct InspectLeg: Tool {
    let description = "Check the simulation status of the blade inspector’s payout."
    @Generable struct Arguments {
        @Guide(.anyOf(["base"])) var from: String
        @Guide(.anyOf(["ethereum"])) var to: String
    }
    func call(arguments: Arguments) async throws -> String {
        "Simulated delay · waiting for Ethereum confirmation"
    }
}

enum F18E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [InspectLeg()])
        do {
            _ = try await session.respond(to: "Call InspectLeg for the simulated Base to Ethereum route. Report the delay.",
                                          contextOptions: .init())
        } catch LanguageModelError.refusal, LanguageModelError.guardrailViolation {
            input.progress("Model declined. Showing the available transcript metadata.")
        }
        var rows = ["Simulated · \(Bounty.blade.funding.chain.rawValue) → \(Bounty.blade.legs[0].chain.rawValue)"]
        for entry in session.transcript {
            switch entry {
            case .toolCalls(let calls): rows += calls.map { "Requested · \($0.toolName)" }
            case .toolOutput(let output): rows.append("Returned · \(output.toolName)")
            case .response: rows.append("Response received")
            default: break
            }
        }
        return rows.count == 1 ? rows[0] + "\nNo tool events recorded." : rows.joined(separator: "\n")
    }
}
