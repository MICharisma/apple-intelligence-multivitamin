import Foundation
import FoundationModels
import MultivitaminSupport
import SwiftUI

// region: if-debug-1
// focus: #if DEBUG
#if DEBUG
// endregion: if-debug-1
@MainActor @Observable final class TipMeter {
    static let shared = TipMeter()
    var summary = "Run F10E01 or generate a note here."

    func record(_ usage: LanguageModelSession.Usage, since start: ContinuousClock.Instant) {
        // region: languagemodelsession-usage-2
        // focus: usage.output.totalTokenCount
        let counts = "\(usage.input.totalTokenCount) in · \(usage.output.totalTokenCount) out"
        summary = "\(counts) · \(start.duration(to: .now))"
        // endregion: languagemodelsession-usage-2
    }
}

private struct TipMeasurements: View {
    var body: some View {
        DisclosureGroup("Last counter request") {
            Text(TipMeter.shared.summary).monospacedDigit()
        }
    }
}
#endif

@MainActor func counterMeasurements() -> AnyView {
    #if DEBUG
    AnyView(TipMeasurements())
    #else
    AnyView(EmptyView())
    #endif
}

enum F18E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        #if DEBUG
        let desk = LanguageModelSession(model: try ModelCheck.local())
        let start = ContinuousClock.now
        let reply = try await desk.respond(to: "Thank the Bergen boatwright for an extra lofting hour. One line.")
        TipMeter.shared.record(reply.usage, since: start)
        return reply.content
        #else
        return "Open a Debug build to inspect the last counter request."
        #endif
    }
}
