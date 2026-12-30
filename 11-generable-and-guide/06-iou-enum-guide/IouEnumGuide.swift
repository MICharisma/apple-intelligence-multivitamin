import Foundation
import FoundationModels
import MultivitaminSupport

@Generable enum OvertimeReason: String {
    case lateProof
    case pressCleanup
    case delivery
}

@Generable
struct OvertimeSlip {
    @Guide(description: "Use lateProof for a corrected impression, pressCleanup for washing or delivery for transport.")
    var reason: OvertimeReason
    @Guide(.range(1...24)) var hours: Int
}

enum F11E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let draft = try await session.respond(to: input.text, generating: OvertimeSlip.self).content
        return "Proposed reason · \(draft.reason.rawValue)\nHours · \(draft.hours)"
    }
}
