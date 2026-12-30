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
        let reader = OCRTool()
        #endif
        let session = LanguageModelSession(model: try ModelCheck.visual(), tools: [reader])
        let answer = try await session.respond {
            "Use OCR on any visible sign. Describe the visible path and quote legible words. Leave the identity of the sweeper open."
            Attachment(photo).label("dawn-path")
        }
        return "\(ModelCheck.trace(session))\nUnsealed observation · \(answer.content)"
    }
}
