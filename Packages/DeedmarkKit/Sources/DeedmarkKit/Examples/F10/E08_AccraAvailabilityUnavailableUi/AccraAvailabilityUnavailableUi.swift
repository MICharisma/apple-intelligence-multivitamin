import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let source = Evidence.silt.record
        // region: availability-1
        // focus: guard case .available
        guard case .available = SystemLanguageModel.default.availability else {
            return "Review manually\n\(source)"
        }
        // endregion: availability-1
        // region: respond-to-2
        // focus: session.respond
        let session = LanguageModelSession()
        let check = try await session.respond(to: "Make one verification question from this report. \(source)")
        return "\(source)\n\nCheck · \(check.content)"
        // endregion: respond-to-2
    }
}
