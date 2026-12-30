import AppIntents
import Foundation
import FoundationModels
import MultivitaminSupport

struct WorkshopFlag: TransientAppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Partner copy setting")
    @Property(title: "Allow sample partner") var enabled: Bool
    var displayRepresentation: DisplayRepresentation { .init(title: "Partner copy") }

    func writer() -> (any LanguageModel)? {
        guard enabled else { return nil }
        return ReplayModel("Pass the copper plate to the evening shift.")
    }
}

enum F16E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let flag = WorkshopFlag()
        flag.enabled = input.text == "enable"
        guard let writer = flag.writer() else { return "Partner disabled. Keep the handoff in the workshop." }
        return try await "Local replay · " + LanguageModelSession(model: writer).respond(to: "Write a plate handoff.").content
    }
}
