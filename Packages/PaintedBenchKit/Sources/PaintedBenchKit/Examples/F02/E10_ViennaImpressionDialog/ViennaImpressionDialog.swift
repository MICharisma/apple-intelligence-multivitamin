import AppIntents
import Foundation
import MultivitaminSupport

struct InspectPlateWear: AppIntent {
    static let title: LocalizedStringResource = "Listen for plate wear"

    // region: opensintent-1
    // focus: ProvidesDialog & OpensIntent
    func perform() async throws -> some IntentResult & ProvidesDialog & OpensIntent {
    // endregion: opensintent-1
        // region: result-opensintent-dialog-2
        // focus: StartBenchCritique()
        .result(opensIntent: StartBenchCritique(),
                dialog: "\(Work.plate.observation) Open the Albertina assay.")
        // endregion: result-opensintent-dialog-2
    }
}

enum F02E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try await InspectPlateWear().perform()
        return "\(Work.plate.observation)\nContinue in F01E09."
    }
}
