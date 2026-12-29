import Foundation
import FoundationModels
import MultivitaminSupport

enum F15E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let shifts = try input.positiveAmount(limit: 2_000)
        let hours = (1...shifts).map { $0.isMultiple(of: 3) ? -1 : 2 }
        let lines = hours.enumerated().map { "Shift \($0.offset + 1) · signed overtime \($0.element) hours" }
        let transcript = lines.joined(separator: "\n")
        // region: tokencount-for-1
        // focus: model.tokenCount(for: transcript)
        let tokens = try await model.tokenCount(for: transcript)
        // endregion: tokencount-for-1
        let compact = "\(shifts) print-room shifts · signed balance \(hours.reduce(0, +)) hours"
        // region: contextsize-2
        // focus: model.contextSize - 768
        let compress = tokens > model.contextSize - 768
        // endregion: contextsize-2
        let prompt = compress ? compact : transcript
        let session = LanguageModelSession(model: model)
        let result = try await session.respond(to: "Write a single closing note about the record. Do no arithmetic.\n\(prompt)")
        return "\(tokens)/\(model.contextSize) input tokens · \(compress ? "summary" : "full history")\n\(compact)\n\(result.content)"
    }
}
