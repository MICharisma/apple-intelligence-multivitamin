import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        let style = Instructions(
            "Write one warm sign for a pastry counter, at most twelve words. Tips are optional. Offer no goods or prices."
        )
        let session = LanguageModelSession(model: model, instructions: style)
        #if DEBUG
        let start = ContinuousClock.now
        #endif
        let sign = try await session.respond(to: input.text)
        #if DEBUG
        TipMeter.shared.record(sign.usage, since: start)
        #endif
        return sign.content
    }
}
