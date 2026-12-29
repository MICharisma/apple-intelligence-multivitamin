import Foundation
import FoundationModels
import MultivitaminSupport

struct ApprovedSeal: Tool {
    let description = "Issue the one reviewed workshop citation."
    let desk: SealDesk
    let evidence: Evidence
    let citation: String
    @Generable struct Arguments { @Guide(.anyOf(["witness"])) var grade: String }

    func call(arguments: Arguments) async throws -> String {
        guard arguments.grade == "witness" else { throw DeskError("This approval covers a witness seal only.") }
        try Task.checkCancellation()
        return try await desk.issue(evidence, grade: .witness, citation: citation).id
    }
}

enum F15E07 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let session = LanguageModelSession(model: try ModelCheck.visual())
        let frame = try input.photo()
        let draft = try await session.respond(generating: PathCertificateDraft.self) {
            "Describe a visible walking path. A sign alone is insufficient. Ask one question about the evidence."
            Attachment(frame)
        }.content
        guard draft.showsPath else { return "No path visible. Register unchanged." }
        // region: lessoninput-confirm-1
        // focus: await input.confirm
        guard await input.confirm("Issue a private witness seal for Aiko’s sweep?\n\(draft.observation)") else {
            return "Draft declined. Register unchanged."
        }
        // endregion: lessoninput-confirm-1
        // region: tool-2
        // focus: ApprovedSeal(desk:
        let tool = ApprovedSeal(desk: .shared, evidence: .stones, citation: draft.observation)
        // endregion: tool-2
        let id = try await tool.call(arguments: .init(grade: "witness"))
        return "Workshop seal · \(id)\n\(draft.observation)"
    }
}
