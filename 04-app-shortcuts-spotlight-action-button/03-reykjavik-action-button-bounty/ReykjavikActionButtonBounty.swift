import AppIntents
import Foundation
import MultivitaminSupport

enum F04E03 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let chain = ChainID.base
        let posting = PostBladeBounty()
        posting.funding = chain
        guard posting.funding == Bounty.blade.funding.chain else { throw DeskError("Check the Base hold.") }
        return "Post Base hold · \(Bounty.blade.funding.line)"
    }
}
