import Foundation
import FoundationModels
import MultivitaminSupport

@Generable
struct ProposedCertificate {
    @Generable struct EvidenceRef {
        @Guide(.constant("K-71")) var reference: String
        @Guide(.constant("photo")) var kind: String
    }
    var evidence: EvidenceRef
    @Guide(description: "One past-tense sentence describing the observed deed.") var citation: String
}

enum F11E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local())
        let draft = try await session.respond(to: Evidence.stones.record, generating: ProposedCertificate.self).content
        return "Unsealed · \(draft.evidence.reference) · \(draft.evidence.kind)\n\(draft.citation)"
    }
}
