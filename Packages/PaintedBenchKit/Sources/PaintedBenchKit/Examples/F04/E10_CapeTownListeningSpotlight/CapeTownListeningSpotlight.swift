import AppIntents
import Foundation
import MultivitaminSupport

public struct RevisitArrangement: AppIntent {
    public init() {}
    public static let title: LocalizedStringResource = "Find the District Six listening notes"
    // region: intentdescription-1
    // focus: searchKeywords:
    public static let description = IntentDescription(
        "Read the latest assessment at the listening room.",
        categoryName: "Critique", searchKeywords: ["highlife", "horns", "arrangement"])
    // endregion: intentdescription-1
    @MainActor public func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // region: returnsvalue-2
        // focus: Work.highlife.observation
        .result(value: CritiqueDesk.shared.cards[Work.highlife.id]?.summary ?? Work.highlife.observation)
        // endregion: returnsvalue-2
    }
}

enum F04E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        try await RevisitArrangement().perform().value ?? "No listening note."
    }
}
