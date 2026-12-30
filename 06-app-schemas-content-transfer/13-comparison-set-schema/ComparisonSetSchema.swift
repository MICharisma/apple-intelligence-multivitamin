import AppIntents
import Foundation
import MultivitaminCatalog
import MultivitaminSupport

struct ComparisonSet: Codable {
    struct Entry: Codable {
        let id: String
        let title: String
    }
    let briefs: [Entry]

    func transfer() throws -> DeskHandoff {
        guard briefs.count == 3, Set(briefs.map(\.id)).count == 3 else {
            throw DeskError("Select three different briefs.")
        }
        let items = Dictionary(uniqueKeysWithValues: briefs.map { ($0.id, $0.title) })
        return DeskHandoff(.comparison, reference: "harbour-3", from: .paintedBench, to: .paintedBench, fields: items)
    }
}

enum F06E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let options = ComparisonSet(briefs: [
            .init(id: Work.gallery.id, title: Work.gallery.title),
            .init(id: "WEL-9", title: "Tidal shade at the ramp"),
            .init(id: "WEL-10", title: "Wind ribbons above the ferry gate")
        ])
        return try options.transfer().jsonText()
    }
}
