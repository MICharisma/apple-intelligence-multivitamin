import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct CaptureShawlNote: AppIntent {
    static let title: LocalizedStringResource = "Prepare a dictated shawl IOU"
    // region: parameter-1
    // focus: var dictation: String
    @Parameter(title: "Count and favor") var dictation: String
    // endregion: parameter-1

    func note() throws -> DeskHandoff {
        // region: split-2
        // focus: maxSplits: 1
        let parts = dictation.split(maxSplits: 1, whereSeparator: \.isWhitespace)
        guard parts.count == 2, let count = Int(parts[0]), (1...100).contains(count),
              !parts[1].trimmingCharacters(in: .whitespaces).isEmpty else {
            throw DeskError("Begin with a number from 1 through 100, then name the favor.")
        }
        // endregion: split-2
        return DeskHandoff(.iou, reference: Workshop.shawl.id, from: .chitbook, to: .chitbook,
                           fields: ["count": String(count), "favor": String(parts[1])])
    }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        .result(value: try note().jsonText())
    }
}

enum F06E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let capture = CaptureShawlNote()
        capture.dictation = input.text
        return try capture.note().jsonText()
    }
}
