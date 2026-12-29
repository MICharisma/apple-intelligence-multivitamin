import Foundation
import FoundationModels
import MultivitaminSupport
import StoreKit

struct ShedJar: Tool {
    let description = "Read the Bergen tip jar’s local price and the number of lofting tips."
    @Generable struct Arguments { var includeCount: Bool }

    func call(arguments: Arguments) async throws -> String {
        let price = try await VenueDesk.shared.product(for: .loft).displayPrice
        guard arguments.includeCount else { return price }
        let count = await VenueDesk.shared.tips.filter { $0.offering == .loft }.count
        return "\(price) · \(count) tips"
    }
}

enum F12E11 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await VenueDesk.shared.load()
        // region: tool-1
        // focus: ShedJar(), EntitlementLookup()
        let tools: [any Tool] = [ShedJar(), EntitlementLookup()]
        // endregion: tool-1
        let session = LanguageModelSession(model: try ModelCheck.local(), tools: tools)
        let result = try await session.respond(to: "Check the Bergen jar with count and the District Six membership. Call both tools.")
        // region: transcript-toolcalls-2
        // focus: case .toolCalls
        let batches = session.transcript.compactMap { entry -> String? in
            guard case .toolCalls(let calls) = entry else { return nil }
            return calls.map(\.toolName).joined(separator: " + ")
        }
        // endregion: transcript-toolcalls-2
        return "Batches · \(batches.joined(separator: " → "))\n\(result.content)"
    }
}
