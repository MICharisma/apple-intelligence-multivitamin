import Foundation
import FoundationModels
import MultivitaminSupport

struct FindChits: Tool {
    let description = "Find open marks by a neighbor’s name. Return their exact signed amounts."
    @Generable struct Arguments { var neighbor: String }

    func call(arguments: Arguments) async throws -> String {
        let lines = await MainActor.run {
            Ledger.shared.book.filter {
                !$0.closed && $0.workshop.neighbor.localizedStandardContains(arguments.neighbor)
            }.map(\.line)
        }
        return lines.isEmpty ? "No open slips for that name." : lines.joined(separator: "\n")
    }
}

enum F12E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [FindChits()])
        let answer = try await session.respond(to: "Use FindChits to list open slips for \(input.text).")
        return "\(ModelCheck.trace(session))\n\(answer.content)"
    }
}
