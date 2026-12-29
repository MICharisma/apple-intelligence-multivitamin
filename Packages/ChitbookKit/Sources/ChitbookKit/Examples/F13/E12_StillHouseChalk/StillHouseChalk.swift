import Foundation
import FoundationModels
import MultivitaminSupport

@Generable struct TallyMarkDraft {
    @Guide(.range(-20...20)) var cooks: Int
    var shift: String
}
@Generable struct ChalkWall {
    @Guide(.maximumCount(8)) var marks: [TallyMarkDraft]
}

enum F13E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let wall = try input.photo()
        // region: generating-1
        // focus: ChalkWall.self
        let result = try await session.respond(generating: ChalkWall.self) {
            "Copy clearly marked still-house shifts, one signed number per line. Skip illegible marks."
            Attachment(wall)
        }.content
        // endregion: generating-1
        // region: generable-2
        // focus: compactMap
        let drafts = result.marks.compactMap { mark -> String? in
            guard mark.cooks != 0, !mark.shift.isEmpty else { return nil }
            return "\(mark.shift) · \(mark.cooks > 0 ? "+" : "")\(mark.cooks) cooks"
        }
        // endregion: generable-2
        return drafts.isEmpty ? "No readable marks." : "Copy candidates\n" + drafts.joined(separator: "\n")
    }
}
