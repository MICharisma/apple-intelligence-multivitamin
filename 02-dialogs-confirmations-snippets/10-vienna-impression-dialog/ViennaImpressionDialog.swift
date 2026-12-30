import AppIntents
import Foundation
import MultivitaminSupport

struct InspectPlateWear: AppIntent {
    static let title: LocalizedStringResource = "Listen for plate wear"

    func perform() async throws -> some IntentResult & ProvidesDialog & OpensIntent {
        .result(opensIntent: StartBenchCritique(),
                dialog: "\(Work.plate.observation) Open the Albertina assay.")
    }
}

enum F02E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try await InspectPlateWear().perform()
        return "\(Work.plate.observation)\nContinue in F01E09."
    }
}
