import Foundation
import FoundationModels
import MultivitaminSupport

struct FindChits: Tool {
    let description = "Find open marks by a neighbor’s name. Return their exact signed amounts."
    @Generable struct Arguments { var neighbor: String }

    func call(arguments: Arguments) async throws -> String {
        // region: tool-call-1
        // focus: await MainActor.run
        let lines = await MainActor.run {
            Ledger.shared.book.filter {
                !$0.closed && $0.workshop.neighbor.localizedStandardContains(arguments.neighbor)
            }.map(\.line)
        }
        // endregion: tool-call-1
        // region: tool-output-2
        // focus: lines.isEmpty
        return lines.isEmpty ? "No open slips for that name." : lines.joined(separator: "\n")
        // endregion: tool-output-2
    }
}

enum F12E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: [FindChits()])
        let answer = try await session.respond(to: "Use FindChits to list open slips for \(input.text).")
        return "\(ModelCheck.trace(session))\n\(answer.content)"
    }
}
