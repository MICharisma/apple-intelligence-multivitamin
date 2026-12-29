import CoreSpotlight
import Foundation
import FoundationModels
import MultivitaminSupport

enum F15E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = Evidence.silt
        let index = SpotlightSearchTool(configuration: .init(sources: [.coreSpotlight]))
        // region: spotlightsearchtool-1
        // focus: tools: [index]
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [index])
        // endregion: spotlightsearchtool-1
        let hit = try await session.respond(to: "Find report A-12 in Accra. Return its reference if found, otherwise say missing.")
        let desk = SealDesk.shared
        // region: languagemodelsession-2
        // focus: desk.active(for: source)
        if let existing = desk.active(for: source) { return "Already filed · \(existing.id)" }
        // endregion: languagemodelsession-2
        guard session.transcript.contains(where: { if case .toolOutput = $0 { true } else { false } }),
              hit.content.localizedStandardContains("A-12") else { return "Check F05E12 and the register by hand." }
        // region: lessoninput-confirm-3
        // focus: await input.confirm
        guard await input.confirm("Issue one private witness seal?\n\(source.record)") else { return "No seal issued." }
        // endregion: lessoninput-confirm-3
        let filing = ApprovedSeal(desk: desk, evidence: source, citation: source.record)
        return try await filing.call(arguments: .init(grade: "witness"))
    }
}
