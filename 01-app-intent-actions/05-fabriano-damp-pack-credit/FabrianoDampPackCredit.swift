import AppIntents
import Foundation
import MultivitaminSupport

public struct CreditDampPack: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Credit a damp-pack shift"
    @Parameter(title: "Sheets", default: 24, inclusiveRange: (1, 500)) var sheets: Int

    @MainActor public func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        let balance = try Ledger.shared.post(sheets, at: .mill, note: "Damp-pack shift")
        return .result(value: balance)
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
