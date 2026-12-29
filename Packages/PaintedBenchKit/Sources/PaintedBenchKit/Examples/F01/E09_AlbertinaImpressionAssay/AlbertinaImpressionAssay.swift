import AppIntents
import Foundation
import MultivitaminSupport

struct StartBenchCritique: AppIntent {
    static let title: LocalizedStringResource = "Begin an Albertina impression assay"
    static let supportedModes: IntentModes = .foreground
    // region: intentdescription-1
    // focus: resultValueName:
    static let description = IntentDescription("Set the plate on the bench.", resultValueName: "Assay reference")
    // endregion: intentdescription-1

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: mainactor-2
        // focus: CritiqueDesk.shared.current = .plate
        CritiqueDesk.shared.current = .plate
        // endregion: mainactor-2
        let draft = "assay-\(CritiqueDesk.shared.current.id)"
        // region: result-value-3
        // focus: value: draft
        return .result(value: draft)
        // endregion: result-value-3
    }
}

enum F01E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let reference = try await StartBenchCritique().perform().value ?? ""
        return "\(reference)\nNext · \(Work.plate.medium.criteria.joined(separator: ", "))"
    }
}
