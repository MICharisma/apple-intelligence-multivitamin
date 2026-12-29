import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct BeginCritique: AppIntent {
    static let title: LocalizedStringResource = "Start a critique from a search result"
    static let description = IntentDescription("Put one identified work on the bench and read its medium-specific criteria.")
    // region: parameter-1
    // focus: description:
    @Parameter(title: "Selected work", description: "The work from Spotlight or the visible catalogue.")
    var subject: BenchEntity
    // endregion: parameter-1

    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<String> {
        CritiqueDesk.shared.current = subject.work
        // region: returnsvalue-2
        // focus: subject.work.medium.criteria
        return .result(value: subject.work.medium.criteria.joined(separator: ", "))
        // endregion: returnsvalue-2
    }
}

enum F07E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        guard let work = try await AccessionQuery().entities(for: [input.text]).first else {
            throw DeskError("Try ALB-441, MAP-7, LYO-4 or WEL-8.")
        }
        let start = BeginCritique()
        start.subject = work
        return try await start.perform().value ?? ""
    }
}
