import AppIntents
import Foundation
import MultivitaminSupport

struct RecordQuinceIOU: AppIntent {
    static let title: LocalizedStringResource = "Owe a quince commission hour"
    @Parameter(title: "Printer") var to: CounterpartyEntity
    @Parameter(title: "Margin note", default: "") var note: String?

    @MainActor func perform() async throws -> some IntentResult & ProvidesDialog & ReturnsValue<Int> {
        guard to.desk == .printRoom else { throw DeskError("Choose the Vera print room.") }
        let balance = try Ledger.shared.post(-1, at: to.desk, note: note ?? "")
        return .result(value: balance, dialog: "\(to.desk.neighbor) · \(balance) hours")
    }
}

enum F01E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = RecordQuinceIOU()
        action.to = CounterpartyEntity(desk: .printRoom)
        action.note = input.text
        _ = try await action.perform()
        return Ledger.shared.open(at: .printRoom).last?.line ?? ""
    }
}
