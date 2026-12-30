import Foundation
import FoundationModels
import MultivitaminSupport

struct MoldShelf: Tool {
    let description = "Find an unlock pack sold at a named guild."

    @Generable struct Arguments {
        @Guide(description: "The city, for example Oaxaca") var city: String
    }

    func call(arguments: Arguments) async throws -> [String] {
        Offering.catalog.compactMap {
            $0.kind == .packs && $0.venue.localizedCaseInsensitiveContains(arguments.city) ? $0.title : nil
        }
    }
}

enum F12E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [MoldShelf()])
        let reply = try await session.respond(to: "Call MoldShelf for \(input.text). Which mold pack can I unlock?")
        return "\(ModelCheck.trace(session))\n\(reply.content)"
    }
}
