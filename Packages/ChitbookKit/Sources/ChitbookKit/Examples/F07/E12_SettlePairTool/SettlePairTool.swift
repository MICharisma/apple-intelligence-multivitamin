import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct SettleKnownMarks: AppIntent {
    static let title: LocalizedStringResource = "Match two workshop marks"
    static let description = IntentDescription("Match an existing credit and an opposite IOU at the same workshop.")
    // region: parameter-1
    // focus: var credit: ChitEntity
    @Parameter(title: "Positive mark") var credit: ChitEntity
    @Parameter(title: "Negative mark") var debt: ChitEntity
    // endregion: parameter-1

    func review() throws -> String {
        let a = credit.mark, b = debt.mark
        guard a.amount > 0, b.amount == -a.amount, a.workshop == b.workshop,
              !a.closed, !b.closed else { throw DeskError("Use opposite, open marks from the same book.") }
        return "Match \(a.line) against \(b.line)?"
    }

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let summary = try review()
        try await requestConfirmation(dialog: "\(summary)")
        // region: requestconfirmation-2
        // focus: Ledger.shared.settle(credit.id, against: debt.id)
        return .result(value: try Ledger.shared.settle(credit.id, against: debt.id))
        // endregion: requestconfirmation-2
    }
}

enum F07E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let marks = try await ChitQuery().entities(for: ["card-1", "card-2"])
        guard let a = marks.first, let b = marks.last, !a.mark.closed else { return "Both Lucanas chits are closed." }
        let matcher = SettleKnownMarks()
        matcher.credit = a
        matcher.debt = b
        return try matcher.review()
    }
}
