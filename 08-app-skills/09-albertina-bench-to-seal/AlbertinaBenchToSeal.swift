import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport
import UniformTypeIdentifiers

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct NominateImpression: AppIntent {
    static let title: LocalizedStringResource = "Prepare an Albertina nomination"
    static let description = IntentDescription("Build a Deedmark review file for a saved ALB-441 score of 85 or above.")
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<IntentFile> {
        guard let card = CritiqueDesk.shared.cards[Work.plate.id] else { throw DeskError("Save the assay first.") }
        let nomination = try card.nomination()
        return .result(value: IntentFile(data: try nomination.data(), filename: "ALB-441.json", type: .json))
    }
}

enum F08E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let frontmatter = [
            "---",
            "name: albertina-bench-to-seal",
            "description: Check whether a saved Albertina print critique can be sent to Deedmark as a nomination.",
            "---"
        ].joined(separator: "\n")
        let guidance = [
            "Use BeginCritique for ALB-441 and ask the curator to check the saved line, burr and plate tone marks. Use NominateImpression only after the curator requests a handoff.",
            "A mean below 85 stays at the bench. At 85 or above offer the review file to Deedmark. That desk decides whether to issue a certificate. Do not round up or promise a seal.",
            "If there is no saved critique, ask the curator to complete the bench review first.",
        ]
        return ([frontmatter] + guidance).joined(separator: "\n\n") + "\n"
    }
}
