import Foundation
import FoundationModels
import MultivitaminSupport

enum AtelierRequest {
    case caption
    case checkout

    func route(using partner: any LanguageModel) async throws -> String {
        switch self {
        case .caption:
            let session = LanguageModelSession(model: partner)
            return try await session.respond(to: "Write a tiny thank-you for the fiddle teacher.").content
        case .checkout:
            return "Review \(Offering.fiddle.title) at the local StoreKit counter."
        }
    }
}

enum F16E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let adapter = ReplayModel("Thanks for staying through the last bow change.")
        let words = try await AtelierRequest.caption.route(using: adapter)
        let counter = try await AtelierRequest.checkout.route(using: adapter)
        return "Local partner replay · \(words)\n\(counter)"
    }
}
