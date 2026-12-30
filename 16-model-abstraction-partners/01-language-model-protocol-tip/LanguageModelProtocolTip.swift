import Foundation
import FoundationModels
import MultivitaminSupport

struct SessionFactory<M: LanguageModel> {
    let backend: M

    func tipDesk() -> LanguageModelSession {
        LanguageModelSession(model: backend,
                             instructions: "Write one optional thank-you for a pastry counter. No purchase terms.")
    }
}

enum F16E01 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let factory = SessionFactory(backend: try ModelCheck.local())
        let answer = try await factory.tipDesk().respond(to: input.text)
        return answer.content
    }
}
