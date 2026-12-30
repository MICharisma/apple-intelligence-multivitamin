import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReadMillBalance: AppIntent {
    static let title: LocalizedStringResource = "Count credited damp-pack sheets"
    static let description = IntentDescription("Read the current sheet total at Fabriano Mill. No marks are added.")
    static let supportedModes: IntentModes = .background

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        .result(value: Ledger.shared.balance(at: .mill))
    }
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
