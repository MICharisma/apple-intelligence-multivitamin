import CoreSpotlight
import Foundation
import FoundationModels
import MultivitaminSupport

struct RevokePreview: Tool {
    var description: String { "Prepare a duplicate-seal review. This will never revoke a certificate." }
    @Generable struct Arguments { var reference: String }

    func call(arguments: Arguments) async throws -> String {
        guard let seal = await SealDesk.shared.seals.first(where: {
            $0.id == arguments.reference && $0.revocation == nil
        }) else { return "No active seal with that reference." }
        return "Review \(seal.id) with the registrar before revoking. No changes made."
    }
}

enum F12E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let search = SpotlightSearchTool(configuration: .init(sources: [.coreSpotlight], guide: .focused()))
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [search, RevokePreview()])
        let reply = try await session.respond(to: """
            Find any indexed Kiyomizu sweep seals. Only for a matching item, preview a duplicate review
            using the item’s exact reference. Never invent a reference.
            """)
        return "\(ModelCheck.trace(session))\n\(reply.content)\nRegister unchanged."
    }
}
