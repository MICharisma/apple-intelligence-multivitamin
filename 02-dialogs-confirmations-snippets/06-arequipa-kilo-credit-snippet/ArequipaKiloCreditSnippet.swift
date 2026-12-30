import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct KiloChip: SnippetIntent {
    static let title: LocalizedStringResource = "Show scour kilos"
    static let isDiscoverable = false
    @Parameter(title: "Kilos") var balance: Int
    init() {}
    init(_ kilos: Int) { balance = kilos }

    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetView {
        .result {
            Text("\(balance) kg").font(.title.bold()).monospacedDigit()
                .padding().background(.teal.opacity(0.15), in: Capsule())
        }
    }
}

struct CheckScourCredit: AppIntent {
    static let title: LocalizedStringResource = "Weigh Arequipa credit"
    @MainActor func perform() async throws -> some IntentResult & ReturnsValue<Int> & ShowsSnippetIntent {
        let kilos = Ledger.shared.balance(at: .scour)
        return .result(value: kilos, snippetIntent: KiloChip(kilos))
    }
}

enum F02E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let kilos = try await CheckScourCredit().perform().value ?? 0
        return "Arequipa · \(kilos) kg"
    }
}
