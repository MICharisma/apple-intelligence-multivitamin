import AppIntents
import Foundation
import MultivitaminSupport

@available(iOS 27.3, macOS 27.3, *)
@AppEntity(.generable)
struct CompositionMark: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Composition mark")
    @Property(title: "Framing", description: "Whole points from zero to one hundred.") var framing: Int
    @Property(title: "Gaze") var gaze: Int
    @Property(title: "Pacing") var pacing: Int
    var displayRepresentation: DisplayRepresentation { .init(title: "Panel marks") }
}

@available(iOS 27.3, macOS 27.3, *)
// region: appentity-generable-1
// focus: .generable
@AppEntity(.generable)
// endregion: appentity-generable-1
struct ScoreSketch: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Panel score sketch")
    // region: property-2
    // focus: var marks: CompositionMark
    @Property(title: "Composition") var marks: CompositionMark
    // endregion: property-2
    @Property(title: "One observable detail") var note: String
    var displayRepresentation: DisplayRepresentation { .init(title: "\(note)") }
}

@available(iOS 27.3, macOS 27.3, *)
@AppIntent(.tool)
struct PreviewComposition: AppIntent {
    static let title: LocalizedStringResource = "Read a provisional panel score"
    static let description = IntentDescription("Validate the Mapo sketch without saving it to the bench.")
    @Parameter(title: "Sketch") var sketch: ScoreSketch

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let marks = sketch.marks
        // region: transientappentity-3
        // focus: ScoreCard(.panel
        let card = try ScoreCard(.panel, marks: [marks.framing, marks.gaze, marks.pacing], reason: sketch.note)
        // endregion: transientappentity-3
        return .result(value: card.summary)
    }
}

enum F07E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        guard #available(iOS 27.3, macOS 27.3, *) else {
            throw DeskError("This Siri AI lesson requires iOS or macOS 27.3 or later.")
        }
        let marks = CompositionMark()
        marks.framing = 90
        marks.gaze = 84
        marks.pacing = Int(input.text) ?? -1
        let sketch = ScoreSketch()
        sketch.marks = marks
        sketch.note = Work.panel.observation
        let check = PreviewComposition()
        check.sketch = sketch
        return try await check.perform().value ?? ""
    }
}
