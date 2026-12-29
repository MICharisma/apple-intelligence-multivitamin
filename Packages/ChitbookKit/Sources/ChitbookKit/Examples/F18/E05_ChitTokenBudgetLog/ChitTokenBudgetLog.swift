import Foundation
import FoundationModels
import MultivitaminSupport
import OSLog

enum F18E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let shifts = (1...7).map { "Day \($0) · \(3 * $0) sheets sent, \(2 * $0) returned" }
        let week = shifts.joined(separator: "\n")
        // region: tokencount-for-1
        // focus: model.tokenCount(for: week)
        let used = try await model.tokenCount(for: week)
        // endregion: tokencount-for-1
        let logger = Logger(subsystem: "studio.micharisma.Chitbook", category: "Token budget")
        // region: logger-2
        // focus: logger.debug
        logger.debug("Mill shifts \(shifts.count, privacy: .public), input tokens \(used, privacy: .public)")
        // endregion: logger-2
        let session = LanguageModelSession(model: model)
        let reply = try await session.respond(to: "Describe the pattern in one sentence.\n\(week)")
        return "Tally text · \(used) tokens\nFull request · \(reply.usage.input.totalTokenCount) tokens\n\(reply.content)"
    }
}
