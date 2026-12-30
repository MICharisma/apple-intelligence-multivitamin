import AppIntents
import Foundation
import MultivitaminSupport

struct PairSettlement: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Matched chits")
    static let defaultQuery = PairQuery()
    let first: String
    let second: String
    var id: String { "\(first)/\(second)" }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(first) against \(second)") }
}

struct PairQuery: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [PairSettlement] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }

    @MainActor func allEntities() async throws -> [PairSettlement] {
        let marks = Ledger.shared.open(at: .shearing)
        return marks.filter { $0.amount > 0 }.flatMap { credit in
            marks.filter { $0.amount == -credit.amount }
                .map { PairSettlement(first: credit.id, second: $0.id) }
        }
    }
}

public struct MatchSecondCard: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Settle two Lucanas chits"
    @Parameter(title: "Two cards") var pair: PairSettlement

    @MainActor public func perform() async throws -> some IntentResult & ProvidesDialog {
        let match = try Ledger.shared.settle(pair.first, against: pair.second)
        return .result(dialog: "\(match)")
    }
}

enum F01E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let pair = try await PairQuery().allEntities().first else { return "No open pair in Lucanas." }
        let action = MatchSecondCard()
        action.pair = pair
        _ = try await action.perform()
        return "Closed \(pair.id). \(Ledger.shared.open(at: .shearing).count) open marks."
    }
}
