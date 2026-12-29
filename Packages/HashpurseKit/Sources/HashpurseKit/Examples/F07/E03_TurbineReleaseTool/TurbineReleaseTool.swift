import AppIntents
import Foundation
import MultivitaminSupport

struct BladePayee: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Turbine payee")
    static let defaultQuery = BladeDestinations()
    let address: ChainAddress
    var id: String { address.id }
    var displayRepresentation: DisplayRepresentation { .init(title: "\(address.nickname) · \(address.chain.rawValue)") }
}

struct BladeDestinations: EnumerableEntityQuery {
    func entities(for identifiers: [String]) async throws -> [BladePayee] {
        try await allEntities().filter { identifiers.contains($0.id) }
    }
    func allEntities() async throws -> [BladePayee] {
        Bounty.blade.legs.map { BladePayee(address: $0.address) }
    }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct ReleaseBladeHold: AppIntent {
    static let title: LocalizedStringResource = "Release the simulated Hellisheiði hold"
    static let description = IntentDescription("Review all three blade payees after posting the Base hold. Simulation only.")
    // region: parameter-1
    // focus: [BladePayee]
    @Parameter(title: "All blade payees") var payees: [BladePayee]
    // endregion: parameter-1

    func verifiedPlan() throws -> Bounty {
        let plan = Bounty.blade
        // region: appentity-2
        // focus: Set(payees.map(\.address))
        guard payees.count == plan.legs.count,
              Set(payees.map(\.address)) == Set(plan.legs.map(\.address)) else {
            throw DeskError("Select the Ethereum inspector and both Solana welders.")
        }
        // endregion: appentity-2
        return plan
    }

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let plan = try verifiedPlan()
        // region: requestconfirmation-3
        // focus: plan.confirmation
        try await requestConfirmation(actionName: .pay, dialog: "\(plan.confirmation)\nRelease as Sigríður?")
        // endregion: requestconfirmation-3
        return .result(value: try Purse.shared.release(plan, by: "Sigríður"))
    }
}

enum F07E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let release = ReleaseBladeHold()
        release.payees = try await BladeDestinations().allEntities()
        return try release.verifiedPlan().confirmation
    }
}
