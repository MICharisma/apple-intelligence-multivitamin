import Foundation
import FoundationModels
import MultivitaminSupport

@InstructionsBuilder
private func galleryReview(_ work: Work) -> Instructions {
    // region: instructionsbuilder-1
    // focus: work.medium.criteria
    "Review a public maquette against these criteria: \(work.medium.criteria.joined(separator: ", "))."
    // endregion: instructionsbuilder-1
    "Distinguish visible shapes from missing measurements. Offer one question for the artist."
}

enum F13E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.visual()
        let session = LanguageModelSession(model: model, instructions: galleryReview(.gallery))
        let photo = try input.photo()
        // region: promptbuilder-2
        // focus: Attachment(photo)
        let reply = try await session.respond {
            Attachment(photo)
            "Installation note: \(input.text)"
        }
        // endregion: promptbuilder-2
        return reply.content
    }
}
