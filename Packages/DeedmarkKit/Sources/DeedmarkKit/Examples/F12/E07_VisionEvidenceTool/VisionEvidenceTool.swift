import Foundation
import FoundationModels
import MultivitaminSupport
import Vision

enum F12E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let photo = try input.photo()
        #if targetEnvironment(simulator)
        let reader = SimulatorTextReader(photo: photo)
        #else
        // region: ocrtool-1
        // focus: OCRTool()
        let reader = OCRTool()
        // endregion: ocrtool-1
        #endif
        let session = LanguageModelSession(model: try ModelCheck.visual(), tools: [reader])
        let answer = try await session.respond {
            "Use OCR on any visible sign. Describe the visible path and quote legible words. Leave the identity of the sweeper open."
            // region: attachment-2
            // focus: .label("dawn-path")
            Attachment(photo).label("dawn-path")
            // endregion: attachment-2
        }
        return "\(ModelCheck.trace(session))\nUnsealed observation · \(answer.content)"
    }
}
