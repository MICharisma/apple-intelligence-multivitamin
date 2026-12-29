import Foundation
import FoundationModels
import MultivitaminSupport

// region: languagemodel-1
// focus: SessionFactory<M: LanguageModel>
struct SessionFactory<M: LanguageModel> {
// endregion: languagemodel-1
    let backend: M

    func tipDesk() -> LanguageModelSession {
        // region: languagemodelsession-2
        // focus: model: backend
        LanguageModelSession(model: backend,
                             instructions: "Write one optional thank-you for a pastry counter. No purchase terms.")
        // endregion: languagemodelsession-2
    }
}

enum F16E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let factory = SessionFactory(backend: try ModelCheck.local())
        let answer = try await factory.tipDesk().respond(to: input.text)
        return answer.content
    }
}
