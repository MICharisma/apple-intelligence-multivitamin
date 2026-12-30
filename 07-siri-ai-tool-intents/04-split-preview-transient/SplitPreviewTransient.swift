import AppIntents
import Foundation
import MultivitaminSupport

struct SplitPreview: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Proposed panel split")
    @Property(title: "Proposed legs") var legs: [SplitLegEntity]
    var displayRepresentation: DisplayRepresentation { .init(title: "Mapo split preview") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct SketchMapoPlan: AppIntent {
    static let title: LocalizedStringResource = "Preview the simulated Mapo split"
    static let description = IntentDescription("Show each chain and fee for panel seven without posting a bounty.")

    func perform() async throws -> some IntentResult & ReturnsValue<SplitPreview> {
        let plan = SplitPreview()
        plan.legs = try await LegQuery().allEntities()
        return .result(value: plan)
    }
}

enum F07E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        guard let draft = try await SketchMapoPlan().perform().value else { throw DeskError("No preview returned.") }
        return draft.legs.map(\.leg.line).joined(separator: "\n")
    }
}
