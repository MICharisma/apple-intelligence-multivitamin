import CoreSpotlight
import Foundation
import FoundationModels
import MultivitaminSupport

enum F15E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = Evidence.silt
        let index = SpotlightSearchTool(configuration: .init(sources: [.coreSpotlight]))
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [index])
        let hit = try await session.respond(to: "Find report A-12 in Accra. Return its reference if found, otherwise say missing.")
        let desk = SealDesk.shared
        if let existing = desk.active(for: source) { return "Already filed · \(existing.id)" }
        guard session.transcript.contains(where: { if case .toolOutput = $0 { true } else { false } }),
              hit.content.localizedStandardContains("A-12") else { return "Check F05E12 and the register by hand." }
        guard await input.confirm("Issue one private witness seal?\n\(source.record)") else { return "No seal issued." }
        let filing = ApprovedSeal(desk: desk, evidence: source, citation: source.record)
        return try await filing.call(arguments: .init(grade: "witness"))
    }
}
