import Foundation
import FoundationModels
import MultivitaminSupport

struct MoldShelf: Tool {
    let description = "Find an unlock pack sold at a named guild."

    // region: generable-1
    // focus: struct Arguments
    @Generable struct Arguments {
        @Guide(description: "The city, for example Oaxaca") var city: String
    }
    // endregion: generable-1

    func call(arguments: Arguments) async throws -> [String] {
        // region: tool-call-2
        // focus: $0.kind == .packs
        Offering.catalog.compactMap {
            $0.kind == .packs && $0.venue.localizedCaseInsensitiveContains(arguments.city) ? $0.title : nil
        }
        // endregion: tool-call-2
    }
}

enum F12E02 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [MoldShelf()])
        let reply = try await session.respond(to: "Call MoldShelf for \(input.text). Which mold pack can I unlock?")
        return "\(ModelCheck.trace(session))\n\(reply.content)"
    }
}
