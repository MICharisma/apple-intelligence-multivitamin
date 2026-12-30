import AppIntents
import Foundation
import MultivitaminSupport

enum F04E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let action = SealDawnSweep()
        action.proof = EvidenceEntity(source: .stones)
        return "Ask Deedmark to certify the swept path\n\(action.proof.source.record)"
    }
}
