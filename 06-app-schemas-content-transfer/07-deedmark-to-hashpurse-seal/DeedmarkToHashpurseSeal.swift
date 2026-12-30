import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct ReleaseEvidence {
    let certificate: Certificate

    func asHandoff() throws -> DeskHandoff {
        guard certificate.evidence == .blade, certificate.revocation == nil else {
            throw DeskError("Use an active blade-inspection seal.")
        }
        return DeskHandoff(.seal, reference: certificate.id, from: .deedmark, to: .hashpurse, fields: [
            "bounty": "bounty.hellisheidi.blade-19", "funding": "base",
            "payouts": "ethereum,solana,solana", "grade": certificate.grade.rawValue
        ])
    }
}

enum F06E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard let proof = SealDesk.shared.active(for: .blade) else {
            throw DeskError("Issue a Hellisheiði blade certificate at the desk, then try again.")
        }
        return try ReleaseEvidence(certificate: proof).asHandoff().jsonText()
    }
}
