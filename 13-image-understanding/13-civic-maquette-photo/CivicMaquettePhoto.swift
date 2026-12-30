import Foundation
import FoundationModels
import MultivitaminSupport

@InstructionsBuilder
private func galleryReview(_ work: Work) -> Instructions {
    "Review a public maquette against these criteria: \(work.medium.criteria.joined(separator: ", "))."
    "Distinguish visible shapes from missing measurements. Offer one question for the artist."
}

enum F13E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.visual()
        let session = LanguageModelSession(model: model, instructions: galleryReview(.gallery))
        let photo = try input.photo()
        let reply = try await session.respond {
            Attachment(photo)
            "Installation note: \(input.text)"
        }
        return reply.content
    }
}
