import AppIntents
import Foundation
import MultivitaminSupport

public struct CreditDampPack: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Credit a damp-pack shift"
    // region: parameter-1
    // focus: inclusiveRange: (1, 500)
    @Parameter(title: "Sheets", default: 24, inclusiveRange: (1, 500)) var sheets: Int
    // endregion: parameter-1

    // region: returnsvalue-2
    // focus: ReturnsValue<Int>
    @MainActor public func perform() async throws -> some IntentResult & ReturnsValue<Int> {
    // endregion: returnsvalue-2
        // region: result-value-3
        // focus: .result(value: balance)
        let balance = try Ledger.shared.post(sheets, at: .mill, note: "Damp-pack shift")
        return .result(value: balance)
        // endregion: result-value-3
    }
}

enum F01E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = CreditDampPack()
        action.sheets = try input.positiveAmount(limit: 500)
        let total = try await action.perform().value ?? 0
        return "Chiara · \(total) sheets at Fabriano"
    }
}
