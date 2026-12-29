import Foundation
import FoundationModels
import MultivitaminSupport

// region: languagemodel-1
// focus: some LanguageModel
func settlementNote(using model: some LanguageModel, balance: Int) async throws -> String {
// endregion: languagemodel-1
    let session = LanguageModelSession(model: model)
    return try await session.respond(to: "One mill receipt. Signed balance in sheets: \(balance).").content
}

enum F16E05 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let balance = Ledger.shared.balance(at: .mill)
        // region: privatecloudcomputelanguagemodel-2
        // focus: if input.text == "cloud"
        if input.text == "cloud" {
            return try await "Cloud · " + settlementNote(using: ModelCheck.cloud(), balance: balance)
        }
        // endregion: privatecloudcomputelanguagemodel-2
        return try await "On device · " + settlementNote(using: ModelCheck.local(), balance: balance)
    }
}
