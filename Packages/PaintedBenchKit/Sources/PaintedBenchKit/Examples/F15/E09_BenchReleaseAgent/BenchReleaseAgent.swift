import Foundation
import FoundationModels
import MultivitaminCatalog
import MultivitaminSupport

extension SessionPropertyValues {
    @SessionPropertyEntry var reviewPrint = false
}

struct BenchProfile: LanguageModelSession.DynamicProfile {
    @SessionProperty(\.reviewPrint) var secondOpinion
    let reviewer: PrivateCloudComputeLanguageModel
    var body: some DynamicProfile {
        if secondOpinion {
            Profile { Instructions("Review the provisional print critique. Keep the same three axes.") }
                .model(reviewer).reasoningLevel(.deep)
        } else {
            Profile { Instructions("Score line, burr and tone on the evidence given. Flag uncertainty.") }
        }
    }
}

@Generable struct PrintReview {
    var marks: PrintMarks
    var needsReview: Bool
}

enum F15E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try ModelCheck.local()
        let reviewer = PrivateCloudComputeLanguageModel()
        let session = LanguageModelSession(profile: BenchProfile(reviewer: reviewer))
        let work = Work.plate
        var draft = try await session.respond(to: work.observation, generating: PrintReview.self).content
        // region: dynamicprofile-1
        // focus: if draft.needsReview
        if draft.needsReview {
            _ = try ModelCheck.cloud()
            session.properties.reviewPrint = true
            draft = try await session.respond(to: "Recheck the observed edge.", generating: PrintReview.self).content
        }
        // endregion: dynamicprofile-1
        let marks = draft.marks
        let card = try ScoreCard(work, marks: [marks.line, marks.burr, marks.tone].map { $0 * 10 }, reason: marks.observation)
        // region: transferable-2
        // focus: guard !draft.needsReview
        guard !draft.needsReview, card.canNominate else { return "Hold for the bench\n\(card.summary)" }
        return try card.nomination().jsonText()
        // endregion: transferable-2
    }
}
