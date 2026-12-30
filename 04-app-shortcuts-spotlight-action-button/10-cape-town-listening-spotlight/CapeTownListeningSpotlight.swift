import AppIntents
import Foundation
import MultivitaminSupport

public struct RevisitArrangement: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Find the District Six listening notes"
    public static let description = IntentDescription(
        "Read the latest assessment at the listening room.",
        categoryName: "Critique", searchKeywords: ["highlife", "horns", "arrangement"])
    @MainActor public func perform() async throws -> some IntentResult & ReturnsValue<String> {
        .result(value: CritiqueDesk.shared.cards[Work.highlife.id]?.summary ?? Work.highlife.observation)
    }
}

enum F04E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await RevisitArrangement().perform().value ?? "No listening note."
    }
}
