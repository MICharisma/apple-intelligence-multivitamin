import AppIntents
import Foundation
import MultivitaminSupport

public struct SpeakBathTally: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Read the morning bite tally"

    @MainActor static var line: String {
        // region: mainactor-1
        // focus: balance(at: .bite)
        let baths = Ledger.shared.balance(at: .bite)
        // endregion: mainactor-1
        return "Bram, the Haarlem book shows \(baths) morning baths."
    }

    // region: providesdialog-2
    // focus: ProvidesDialog
    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        .result(dialog: "\(Self.line)")
    }
    // endregion: providesdialog-2
}

enum F02E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        SpeakBathTally.line
    }
}
