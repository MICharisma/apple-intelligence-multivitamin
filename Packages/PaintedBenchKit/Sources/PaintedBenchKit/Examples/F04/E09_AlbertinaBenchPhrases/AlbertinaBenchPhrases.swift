import AppIntents
import Foundation
import MultivitaminSupport

public struct SetBenchWork: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Bring a work to the bench"
    public static let supportedModes: IntentModes = .foreground
    // region: parameter-1
    // focus: var work: BenchEntity
    @Parameter(title: "Work") public var work: BenchEntity
    // endregion: parameter-1

    @MainActor public func perform() async throws -> some IntentResult {
        // region: appentity-2
        // focus: work.work
        CritiqueDesk.shared.current = work.work
        // endregion: appentity-2
        return .result()
    }
}

enum F04E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let chosen = SetBenchWork()
        chosen.work = BenchEntity(work: .plate)
        return "Put \(chosen.work.work.title) on Painted Bench"
    }
}
