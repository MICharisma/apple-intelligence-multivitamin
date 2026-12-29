import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct StillColumns: SnippetIntent {
    static let title: LocalizedStringResource = "Cook slips before and after"
    static let isDiscoverable = false
    @Parameter(title: "Before") var before: Int
    @Parameter(title: "After") var after: Int
    init() {}
    init(before: Int, after: Int) { self.before = before; self.after = after }

    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetView {
        // region: showssnippetview-1
        // focus: HStack
        .result {
            HStack {
                LabeledContent("Before", value: "\(before)")
                Divider()
                LabeledContent("After", value: "\(after)")
            }.padding()
        // endregion: showssnippetview-1
        }
    }
}

struct CloseCopperShift: AppIntent {
    static let title: LocalizedStringResource = "Match Qamsar cook slips"
    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetIntent {
        let book = Ledger.shared
        let before = book.open(at: .still).count
        _ = try book.settle("copper-1", against: "copper-2")
        // region: snippetintent-2
        // focus: StillColumns(before: before, after:
        return .result(snippetIntent: StillColumns(before: before, after: book.open(at: .still).count))
        // endregion: snippetintent-2
    }
}

enum F02E12 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let book = Ledger.shared
        let before = book.open(at: .still).count
        if before == 0 { return "Both cook slips are closed." }
        _ = try await CloseCopperShift().perform()
        return "Before \(before) · After \(book.open(at: .still).count)"
    }
}
