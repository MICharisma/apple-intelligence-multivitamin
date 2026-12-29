import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct ConceptRubric {
    let work: Work
    func handoff() throws -> DeskHandoff {
        // region: codable-1
        // focus: work.medium == .product
        guard work.medium == .product else { throw DeskError("A product concept is required.") }
        // endregion: codable-1
        // region: transferable-2
        // focus: enumerated()
        let fields = Dictionary(uniqueKeysWithValues: work.medium.criteria.enumerated().map {
            ("criterion-\($0.offset + 1)", $0.element)
        })
        return DeskHandoff(.rubric, reference: work.id, from: .paintedBench, to: .honorarium, fields: fields)
        // endregion: transferable-2
    }
}

enum F06E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try ConceptRubric(work: .hinge).handoff().jsonText()
    }
}
