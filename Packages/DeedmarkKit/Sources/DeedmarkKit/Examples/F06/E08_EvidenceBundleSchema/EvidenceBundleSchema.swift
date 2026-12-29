import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct ThreadExtract: Codable {
    let witnessCount: Int
    let task: String

    // region: codable-1
    // focus: ThreadExtract(witnessCount:
    static func redact(_ proof: Evidence) throws -> Self {
        guard proof == .thread else { throw DeskError("Choose the marionette wrist thread.") }
        return ThreadExtract(witnessCount: 2, task: "Puppet wrist tested after curtain call")
    }
    // endregion: codable-1
}

enum F06E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let excerpt = try ThreadExtract.redact(.thread)
        // region: transferable-2
        // focus: to: .deedmark
        return try DeskHandoff(.evidence, reference: "lyon-wrist", from: .deedmark, to: .deedmark,
                               fields: ["task": excerpt.task, "witnesses": String(excerpt.witnessCount)]).jsonText()
        // endregion: transferable-2
    }
}
