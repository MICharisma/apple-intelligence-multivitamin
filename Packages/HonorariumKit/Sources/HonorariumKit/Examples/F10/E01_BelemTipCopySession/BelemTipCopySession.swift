import Foundation
import FoundationModels
import MultivitaminSupport

enum F10E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.local()
        // region: instructions-1
        // focus: Instructions(
        let style = Instructions(
            "Write one warm sign for a pastry counter, at most twelve words. Tips are optional. Offer no goods or prices."
        )
        // endregion: instructions-1
        // region: languagemodelsession-2
        // focus: instructions: style
        let session = LanguageModelSession(model: model, instructions: style)
        // endregion: languagemodelsession-2
        #if DEBUG
        let start = ContinuousClock.now
        #endif
        // region: respond-to-3
        // focus: input.text
        let sign = try await session.respond(to: input.text)
        // endregion: respond-to-3
        #if DEBUG
        TipMeter.shared.record(sign.usage, since: start)
        #endif
        return sign.content
    }
}
