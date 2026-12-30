import AppIntents
import Foundation
import MultivitaminSupport

struct StartBenchCritique: AppIntent {
    static let title: LocalizedStringResource = "Begin an Albertina impression assay"
    static let supportedModes: IntentModes = .foreground
    static let description = IntentDescription("Set the plate on the bench.", resultValueName: "Assay reference")

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        CritiqueDesk.shared.current = .plate
        let draft = "assay-\(CritiqueDesk.shared.current.id)"
        return .result(value: draft)
    }
}

enum F01E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let reference = try await StartBenchCritique().perform().value ?? ""
        return "\(reference)\nNext · \(Work.plate.medium.criteria.joined(separator: ", "))"
    }
}
