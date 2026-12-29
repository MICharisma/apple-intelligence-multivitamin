import Foundation
import FoundationModels
import MultivitaminSupport

enum AtelierRequest {
    case caption
    case checkout

    func route(using partner: any LanguageModel) async throws -> String {
        // region: languagemodel-1
        // focus: case .caption
        switch self {
        case .caption:
            let session = LanguageModelSession(model: partner)
            return try await session.respond(to: "Write a tiny thank-you for the fiddle teacher.").content
        // endregion: languagemodel-1
        // region: storekit-2
        // focus: case .checkout
        case .checkout:
            return "Review \(Offering.fiddle.title) at the local StoreKit counter."
        }
        // endregion: storekit-2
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
