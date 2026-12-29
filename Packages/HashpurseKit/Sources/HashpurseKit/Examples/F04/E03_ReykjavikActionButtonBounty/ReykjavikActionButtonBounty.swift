import AppIntents
import Foundation
import MultivitaminSupport

enum F04E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appenum-1
        // focus: ChainID.base
        let chain = ChainID.base
        // endregion: appenum-1
        let posting = PostBladeBounty()
        posting.funding = chain
        // region: appshortcut-2
        // focus: Bounty.blade.funding
        guard posting.funding == Bounty.blade.funding.chain else { throw DeskError("Check the Base hold.") }
        // endregion: appshortcut-2
        return "Post Base hold · \(Bounty.blade.funding.line)"
    }
}
