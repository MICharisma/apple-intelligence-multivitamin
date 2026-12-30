import Foundation
import FoundationModels
import MultivitaminSupport

struct RubricFetch: Tool {
    let name = "studioCriteria"
    let description = "Look up assessment criteria for a product or architecture brief. Returns no scores."
    @Generable struct Arguments {
        @Guide(.anyOf(["product", "architecture"])) var department: String
    }

    func call(arguments: Arguments) async throws -> String {
        Medium(rawValue: arguments.department)?.criteria.joined(separator: ", ") ?? "Unknown department"
    }
}

enum F12E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let rubric = RubricFetch()
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [rubric])
        let result = try await session.respond(to: "Use \(rubric.name). Which criteria belong to this brief? \(input.text)")
        return "\(ModelCheck.trace(session))\n\(result.content)"
    }
}
