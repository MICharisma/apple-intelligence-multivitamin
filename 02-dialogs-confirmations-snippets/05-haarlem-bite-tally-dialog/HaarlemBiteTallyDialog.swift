import AppIntents
import Foundation
import MultivitaminSupport

public struct SpeakBathTally: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Read the morning bite tally"

    @MainActor static var line: String {
        let baths = Ledger.shared.balance(at: .bite)
        return "Bram, the Haarlem book shows \(baths) morning baths."
    }

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        .result(dialog: "\(Self.line)")
    }
}

enum F02E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        SpeakBathTally.line
    }
}
