import AppIntents
import Foundation
import MultivitaminSupport
import SwiftUI

struct RadioReceipt: SnippetIntent {
    static let title: LocalizedStringResource = "Lagos host split"
    static let isDiscoverable = false

    @MainActor func perform() async throws -> some IntentResult & ShowsSnippetView {
        let tip = Bounty.radio
        return .result {
            VStack(alignment: .leading) {
                Label(tip.funding.line, systemImage: "bolt")
                ForEach(tip.legs) { leg in Text(leg.line).font(.caption) }
            }.padding()
        }
    }
}

struct PreviewRadioTip: AppIntent {
    static let title: LocalizedStringResource = "Show a Lagos radio tip"
    func perform() async throws -> some IntentResult & ShowsSnippetIntent {
        .result(snippetIntent: RadioReceipt())
    }
}

enum F02E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        _ = try await PreviewRadioTip().perform()
        return Bounty.radio.confirmation
    }
}
