import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct RadioReceipt: SnippetIntent {
    static let title: LocalizedStringResource = "Lagos host split"
    static let isDiscoverable = false

    // region: snippetintent-1
    // focus: ShowsSnippetView
    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetView {
    // endregion: snippetintent-1
        let tip = Bounty.radio
        return .result {
            VStack(alignment: .leading) {
                Label(tip.funding.line, systemImage: "bolt")
                // region: foreach-2
                // focus: ForEach(tip.legs)
                ForEach(tip.legs) { leg in Text(leg.line).font(.caption) }
                // endregion: foreach-2
            }.padding()
        }
    }
}

struct PreviewRadioTip: AppIntent {
    static let title: LocalizedStringResource = "Show a Lagos radio tip"
    func perform() async throws -> some IntentResult & ShowsSnippetIntent {
        // region: showssnippetintent-3
        // focus: snippetIntent: RadioReceipt()
        .result(snippetIntent: RadioReceipt())
        // endregion: showssnippetintent-3
    }
}

enum F02E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try await PreviewRadioTip().perform()
        return Bounty.radio.confirmation
    }
}
