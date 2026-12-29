import AppIntents
import Foundation
import MultivitaminSupport

public struct PostBladeBounty: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Post the Hellisheiði blade bounty"

    // region: appenum-1
    // focus: default: .base
    @Parameter(title: "Escrow chain", default: .base) var funding: ChainID
    // endregion: appenum-1

    @MainActor public func perform() async throws -> some IntentResult & OpensIntent {
        guard funding == Bounty.blade.funding.chain else {
            throw DeskError("The blade hold belongs on Base.")
        }
        try Purse.shared.post(.blade)
        // region: opensintent-2
        // focus: opensIntent: ShowBladeHold()
        return .result(opensIntent: ShowBladeHold())
        // endregion: opensintent-2
    }
}

struct ShowBladeHold: AppIntent {
    static let title: LocalizedStringResource = "Inspect blade hold"
    // region: intentmodes-3
    // focus: .foreground
    static let supportedModes: IntentModes = .foreground
    // endregion: intentmodes-3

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
