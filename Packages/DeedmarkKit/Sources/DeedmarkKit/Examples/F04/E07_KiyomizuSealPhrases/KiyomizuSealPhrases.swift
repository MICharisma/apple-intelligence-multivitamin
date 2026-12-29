import AppIntents
import Foundation
import MultivitaminSupport

enum F04E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: appshortcutphrase-1
        // focus: SealDawnSweep()
        let action = SealDawnSweep()
        // endregion: appshortcutphrase-1
        // region: appentity-2
        // focus: EvidenceEntity(source: .stones)
        action.proof = EvidenceEntity(source: .stones)
        // endregion: appentity-2
        return "Ask Deedmark to certify the swept path\n\(action.proof.source.record)"
    }
}
