import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
// region: appintent-tool-1
// focus: @AppIntent(.tool)
@AppIntent(.tool)
// endregion: appintent-tool-1
struct ReadMillBalance: AppIntent {
    static let title: LocalizedStringResource = "Count credited damp-pack sheets"
    static let description = IntentDescription("Read the current sheet total at Fabriano Mill. No marks are added.")
    static let supportedModes: IntentModes = .background

    // region: returnsvalue-2
    // focus: ReturnsValue<Int>
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        .result(value: Ledger.shared.balance(at: .mill))
    }
    // endregion: returnsvalue-2
}

enum F07E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let tally = try await ReadMillBalance().perform().value ?? 0
        return "\(tally) sheets at the mill"
    }
}
