import AppIntents
import Foundation
import MultivitaminSupport

struct BriefEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated escrow brief")
    static let defaultQuery = BriefQuery()
    let id: String
    @Property(title: "Funding chain") var chain: ChainID
    @Property(title: "Minor units") var amount: Int
    @Property(title: "Released") var released: Bool
    var displayRepresentation: DisplayRepresentation { .init(title: "\(id) · \(amount) \(chain.unit)") }

    init(_ plan: Bounty, released: Bool) {
        id = plan.id
        chain = plan.funding.chain
        amount = Int(plan.funding.units)
        self.released = released
    }
}

struct BriefQuery: EntityPropertyQuery {
    enum Filter {
        case funded(ChainID), over(Int), paid(Bool)
        func matches(_ row: BriefEntity) -> Bool {
            switch self {
            case .funded(let chain): row.chain == chain
            case .over(let minimum): row.amount > minimum
            case .paid(let state): row.released == state
            }
        }
    }
    typealias ComparatorMappingType = Filter

    static var properties: QueryProperties {
        QueryProperties {
            // region: entitypropertyquery-1
            // focus: EqualToComparator
            Property(\BriefEntity.$chain) { EqualToComparator { Filter.funded($0) } }
            // endregion: entitypropertyquery-1
            // region: greaterthancomparator-2
            // focus: GreaterThanComparator
            Property(\BriefEntity.$amount) { GreaterThanComparator { Filter.over($0) } }
            // endregion: greaterthancomparator-2
            Property(\BriefEntity.$released) { EqualToComparator { Filter.paid($0) } }
        }
    }

    static var sortingOptions: SortingOptions { SortingOptions { SortableBy(\BriefEntity.$amount) } }

    @MainActor func suggestedEntities() async throws -> [BriefEntity] {
        Bounty.all.map { BriefEntity($0, released: Purse.shared.released.contains($0.id)) }
    }

    func entities(for identifiers: [String]) async throws -> [BriefEntity] {
        try await suggestedEntities().filter { identifiers.contains($0.id) }
    }

    func entities(matching filters: [Filter], mode: ComparatorMode,
                  sortedBy: [EntityQuerySort<BriefEntity>], limit: Int?) async throws -> [BriefEntity] {
        let matches = try await suggestedEntities().filter { row in
            let tests = filters.map { $0.matches(row) }
            // region: comparatormode-3
            // focus: mode == .and
            return tests.isEmpty || (mode == .and ? !tests.contains(false) : tests.contains(true))
            // endregion: comparatormode-3
        }
        let sorted = matches.sorted { sortedBy.first?.order == .descending ? $0.amount > $1.amount : $0.amount < $1.amount }
        return Array(sorted.prefix(limit ?? sorted.count))
    }
}

enum F03E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let results = try await BriefQuery().entities(matching: [.funded(.solana), .over(20_000_000), .paid(false)],
                                                      mode: .and, sortedBy: [], limit: 5)
        return results.isEmpty ? "No matching holds." : results.map { "\($0.id) · \($0.amount) lamports" }.joined(separator: "\n")
    }
}
