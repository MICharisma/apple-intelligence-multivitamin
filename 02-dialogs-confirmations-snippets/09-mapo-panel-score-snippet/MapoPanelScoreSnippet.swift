import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct PanelMeters: SnippetIntent {
    static let title: LocalizedStringResource = "Mapo composition meters"
    static let isDiscoverable = false
    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetView {
        guard let card = CritiqueDesk.shared.cards[Work.panel.id] else { throw DeskError("Score panel seven first.") }
        let rows = Array(zip(card.work.medium.criteria, card.marks))
        return .result {
            VStack(alignment: .leading) {
                ForEach(rows, id: \.0) { row in
                    ProgressView(row.0, value: Double(row.1), total: 100)
                }
            }.padding()
        }
    }
}

struct ReviewPanelSeven: AppIntent {
    static let title: LocalizedStringResource = "Review Mapo panel seven"
    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetIntent {
        try CritiqueDesk.shared.assess(.panel, marks: [90, 84, 94], reason: Work.panel.observation)
        return .result(snippetIntent: PanelMeters())
    }
}

enum F02E09 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try await ReviewPanelSeven().perform()
        return CritiqueDesk.shared.cards[Work.panel.id]?.summary ?? ""
    }
}
