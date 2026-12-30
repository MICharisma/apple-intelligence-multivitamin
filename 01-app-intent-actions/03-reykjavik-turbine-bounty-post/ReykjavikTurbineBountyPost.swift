import AppIntents
import Foundation
import MultivitaminSupport

public struct PostBladeBounty: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Post the Hellisheiði blade bounty"

    @Parameter(title: "Escrow chain", default: .base) var funding: ChainID

    @MainActor public func perform() async throws -> some IntentResult & OpensIntent {
        guard funding == Bounty.blade.funding.chain else {
            throw DeskError("The blade hold belongs on Base.")
        }
        try Purse.shared.post(.blade)
        return .result(opensIntent: ShowBladeHold())
    }
}

struct ShowBladeHold: AppIntent {
    static let title: LocalizedStringResource = "Inspect blade hold"
    static let supportedModes: IntentModes = .foreground

    @MainActor func perform() async throws -> some IntentResult {
        Purse.shared.selected = Bounty.blade.id
        return .result()
    }
}

enum F01E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = PostBladeBounty()
        action.funding = .base
        _ = try await action.perform()
        return Bounty.blade.confirmation
    }
}
