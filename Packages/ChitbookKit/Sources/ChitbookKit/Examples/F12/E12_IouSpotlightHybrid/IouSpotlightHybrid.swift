import CoreSpotlight
import Foundation
import FoundationModels
import MultivitaminSupport

struct RewriteTally: Tool {
    let description = "Rewrite a signed number of Fabriano sheets as a ledger caption."
    @Generable struct Arguments { @Guide(.range(-10_000...10_000)) var sheets: Int }

    func call(arguments: Arguments) async throws -> String {
        // region: tool-call-1
        // focus: switch arguments.sheets
        switch arguments.sheets {
        case 0: "Balanced"
        case let debit where debit < 0: "Owed · \(-debit) sheets"
        case let credit: "Credit · \(credit) sheets"
        }
        // endregion: tool-call-1
    }
}

enum F12E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: spotlightsearchtool-2
        // focus: .focused(.items)
        let index = SpotlightSearchTool(configuration: .init(sources: [.coreSpotlight], guide: .focused(.items)))
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [index, RewriteTally()])
        // endregion: spotlightsearchtool-2
        let answer = try await session.respond(to: """
            Look up Fabriano sheets. Send the signed count from just the first hit to RewriteTally.
            If none are listed, say so. Keep the original unit.
            """)
        return "\(ModelCheck.trace(session))\n\(answer.content)"
    }
}
