import Foundation
import FoundationModels
import MultivitaminSupport
import Vision

struct PlateRubric: Tool {
    let description = "Return the print rubric for a plate label."
    @Generable struct Arguments { var inventory: String }

    func call(arguments: Arguments) async throws -> String {
        // region: tool-call-1
        // focus: Work.plate.id
        guard arguments.inventory == Work.plate.id else { return "Check the plate number." }
        // endregion: tool-call-1
        return Medium.print.criteria.joined(separator: ", ")
    }
}

enum F12E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let impression = try input.photo()
        #if targetEnvironment(simulator)
        let reader = SimulatorTextReader(photo: impression)
        #else
        let reader = OCRTool()
        #endif
        // region: ocrtool-2
        // focus: reader, PlateRubric()
        let session = LanguageModelSession(model: try ModelCheck.visual(),
                                           tools: [reader, PlateRubric()])
        // endregion: ocrtool-2
        let answer = try await session.respond {
            "Call \(reader.name) first, then ask PlateRubric for the axes matching the inventory label."
            Attachment(impression)
        }
        let outputs = session.transcript.compactMap { entry -> String? in
            if case .toolOutput(let result) = entry { return result.toolName }
            return nil
        }
        guard outputs.contains(reader.name), outputs.contains(PlateRubric().name) else {
            return "\(ModelCheck.trace(session))\nThe tool pair did not finish. Verify the label manually."
        }
        return "\(ModelCheck.trace(session))\n\(answer.content)"
    }
}
