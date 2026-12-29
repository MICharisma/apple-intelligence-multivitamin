import AppIntents
import Foundation
import MultivitaminSupport

struct SplitLegEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Simulated payout leg")
    static let defaultQuery = LegQuery()
    let leg: SplitLeg
    var id: String { leg.id }
    // region: displayrepresentation-1
    // focus: leg.line
    var displayRepresentation: DisplayRepresentation { .init(title: "\(leg.line)") }
    // endregion: displayrepresentation-1
}

struct LegQuery: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [SplitLegEntity] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }

    func allEntities() async throws -> [SplitLegEntity] {
        Bounty.mapo.legs.map(SplitLegEntity.init)
    }
}

struct PlanMapoSplit: AppIntent {
    static let title: LocalizedStringResource = "Plan a Mapo panel split"
    // region: parameter-2
    // focus: [SplitLegEntity]
    @Parameter(title: "Destinations") var legs: [SplitLegEntity]
    // endregion: parameter-2

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let expected = Bounty.mapo.legs
        // region: returnsvalue-3
        // focus: Set(legs.map(\.id))
        guard legs.count == expected.count, Set(legs.map(\.id)) == Set(expected.map(\.id)) else {
            throw DeskError("Include the cleaner, letterer and inker once each.")
        }
        // endregion: returnsvalue-3
        return .result(value: legs.map(\.leg.line).joined(separator: "\n"))
    }
}

enum F01E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = PlanMapoSplit()
        action.legs = try await LegQuery().allEntities()
        return try await action.perform().value ?? ""
    }
}
