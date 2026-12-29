import Foundation
import FoundationModels
import MultivitaminSupport

struct PanelAllowance: Tool {
    let description = "List the simulated cleaner and letterer allowances for panel seven."
    @Generable struct Arguments { @Guide(.anyOf(["panel-7"])) var reference: String }

    func call(arguments: Arguments) async throws -> [String] {
        Self.rows
    }

    static var rows: [String] {
        // region: tool-call-1
        // focus: case .solana, .lightning
        Bounty.mapo.legs.compactMap { leg in
            switch leg.chain {
            case .solana, .lightning: "\(leg.address.nickname) · \(leg.units) \(leg.chain.unit)"
            default: nil
            }
        }
        // endregion: tool-call-1
    }
}

enum F13E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let model = try ModelCheck.visual()
        let panel = try input.photo()
        // region: attachment-2
        // focus: Attachment(panel)
        let task = try await LanguageModelSession(model: model).respond {
            "In one sentence, identify a lettering or cleanup task in this drawing. If unrelated, say so."
            Attachment(panel)
        }
        // endregion: attachment-2
        // region: languagemodelsession-3
        // focus: tools: [PanelAllowance()]
        let desk = LanguageModelSession(model: model, tools: [PanelAllowance()])
        // endregion: languagemodelsession-3
        _ = try await desk.respond(to: "Look up PanelAllowance for panel-7. Task: \(task.content)")
        return ([task.content, ModelCheck.trace(desk)] + PanelAllowance.rows).joined(separator: "\n")
    }
}
