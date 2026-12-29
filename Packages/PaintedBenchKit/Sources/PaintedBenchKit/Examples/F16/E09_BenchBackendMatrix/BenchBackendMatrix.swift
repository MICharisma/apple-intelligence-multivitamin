import Foundation
import FoundationModels
import MultivitaminSupport

enum ReviewBackend: String, CaseIterable {
    case system, cloud, coreAI, mlx

    // region: languagemodel-1
    // focus: -> (any LanguageModel)?
    @MainActor func load() async throws -> (any LanguageModel)? {
        switch self {
        case .system: try ModelCheck.local()
        case .cloud: try ModelCheck.cloud()
        case .coreAI: try await WorkshopModels.coreAI?()
        case .mlx: try await WorkshopModels.mlx?()
        }
    }
    // endregion: languagemodel-1
}

enum F16E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let prompt = "Rate line, burr and tone out of ten. \(Work.plate.observation)"
        var rows: [String] = []
        for backend in ReviewBackend.allCases {
            try Task.checkCancellation()
            do {
                guard let model = try await backend.load(), model.capabilities.contains(.guidedGeneration) else {
                    rows.append("\(backend.rawValue) · unavailable for guided output")
                    continue
                }
                // region: generating-2
                // focus: PrintMarks.self
                let session = LanguageModelSession(model: model)
                let marks = try await session.respond(to: prompt, generating: PrintMarks.self).content
                // endregion: generating-2
                rows.append("\(backend.rawValue) · \(marks.line), \(marks.burr), \(marks.tone)")
            } catch {
                try Task.checkCancellation()
                rows.append("\(backend.rawValue) · \(error.localizedDescription)")
            }
            input.progress(rows.joined(separator: "\n"))
        }
        return rows.joined(separator: "\n")
    }
}
